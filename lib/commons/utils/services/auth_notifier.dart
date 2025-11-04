// lib/commons/app/auth_provider.dart
import 'dart:async';

import 'package:em_signer_flutter/commons/data/models/user_model.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/api_config_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  print('Creating AuthNotifier...');
  final localStorageService = ref.watch(centralizedLocalStorageProvider);
  return AuthNotifier(localStorageService, ref);
})
  ..registerProvider();

class AuthState {
  final bool isLoggedIn;
  final UserEntity? user;

  const AuthState({
    this.isLoggedIn = false,
    this.user,
  });

  AuthState copyWith({
    bool? isLoggedIn,
    UserEntity? user,
  }) {
    return AuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      user: user ?? this.user,
    );
  }

  @override
  toString() {
    return 'AuthState(isLoggedIn: $isLoggedIn, user: $user)';
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final Ref ref;
  final CentralizedLocalStorageService _localStorageService;
  static const String userStorageKey = 'user_profile';
  bool _mounted = true;

  AuthNotifier(this._localStorageService, this.ref) : super(const AuthState()) {
    print('AuthNotifier initialized');
  }

  final _authStatusController = StreamController<bool>.broadcast();
  Stream<bool> get authStatusStream => _authStatusController.stream;

  @override
  void dispose() {
    _mounted = false;
    super.dispose();
  }

  updateIsESignaturePinSet(bool isSet) {
    state =
        state.copyWith(user: state.user!.copyWith(iseSignaturePINSet: isSet));
  }

  // Helper method to check if the notifier is still mounted
  void _checkMounted() {
    if (!_mounted) {
      throw StateError(
          'Tried to use AuthNotifier after `dispose` was called. Consider checking `mounted`.');
    }
  }

  Future<void> checkAuthState() async {
    _checkMounted();
    print('Checking auth state...');
    try {
      final userJson = await _localStorageService.getData(userStorageKey);
      print('User JSON from storage: $userJson');

      if (!_mounted) return; // Check mounted after async operation

      if (userJson != null) {
        final Map<String, dynamic> typedJson =
            convertToStringDynamicMap(userJson);

        try {
          if (!_mounted) return; // Check mounted before state update

          final userModel = UserModel.fromJson(typedJson);
          final userEntity = userModel.toEntity();

          if (userModel.token != null) {
            state = AuthState(isLoggedIn: true, user: userEntity);
            print('Auth state set to true - valid token found');
            return;
          }
        } catch (e) {
          print('Error parsing UserModel: $e');
        }
      }

      if (!_mounted) return;
      print('No valid user data found, setting auth state to logged out');
      state = const AuthState(isLoggedIn: false, user: null);
    } catch (e) {
      if (!_mounted) return;
      print('Error checking auth state: $e');
      state = const AuthState(isLoggedIn: false, user: null);
    }
    print('Auth state is: ${state.isLoggedIn}');
  }

  Future<void> login() async {
    _checkMounted();
    print('Login called');
    try {
      final userJson = await _localStorageService.getData(userStorageKey);

      if (!_mounted) return;

      if (userJson != null) {
        final Map<String, dynamic> typedJson =
            convertToStringDynamicMap(userJson);

        try {
          if (!_mounted) return;

          final userModel = UserModel.fromJson(typedJson);
          final userEntity = userModel.toEntity();
          state = AuthState(isLoggedIn: true, user: userEntity);
          print('User loaded from storage and auth state updated');
          _authStatusController.add(true);
        } catch (e) {
          print('Error parsing UserModel: $e');
        }
        // }
      }
    } catch (e) {
      if (!_mounted) return;
      print('Error during login: $e');
      state = const AuthState(isLoggedIn: false, user: null);
      throw Exception('Failed to initialize user session');
    }
  }

  Future<void> logout() async {
    _checkMounted();
    try {
      await _localStorageService.deleteData(userStorageKey);
      await _localStorageService.deleteData('selectedRegion');

      if (!_mounted) return;

      // Reset all registered providers
      ProviderRegistry.resetAll(ref.container);

      if (!_mounted) return;
      state = const AuthState(isLoggedIn: false, user: null);

      print('Logout completed successfully');
      _authStatusController.add(false);
    } catch (e) {
      if (!_mounted) return;
      print('Error during logout: $e');
      state = const AuthState(isLoggedIn: false, user: null);
      rethrow;
    }
  }

  UserEntity? get currentUser {
    _checkMounted();
    return state.user;
  }
}

// Helper method to recursively convert Map<dynamic, dynamic> to Map<String, dynamic>
Map<String, dynamic> convertToStringDynamicMap(dynamic item) {
  if (item is Map) {
    return item.map((key, value) {
      if (value is Map) {
        return MapEntry(key.toString(), convertToStringDynamicMap(value));
      } else if (value is List) {
        return MapEntry(key.toString(), convertListItems(value));
      } else {
        return MapEntry(key.toString(), value);
      }
    });
  }
  return {};
}

// Helper method to handle list items
List<dynamic> convertListItems(List items) {
  return items.map((item) {
    if (item is Map) {
      return convertToStringDynamicMap(item);
    } else if (item is List) {
      return convertListItems(item);
    }
    return item;
  }).toList();
}
