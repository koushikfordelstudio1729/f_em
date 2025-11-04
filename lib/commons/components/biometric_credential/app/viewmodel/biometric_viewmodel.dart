// lib/commons/components/biometric_credential/app/viewmodel/biometric_viewmodel.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:local_auth/local_auth.dart';
import '../../domain/entities/biometric_credential_entity.dart';
import '../../domain/usecases/check_biometric_available_usecase.dart';
import '../../domain/usecases/check_biometric_enabled_usecase.dart';
import '../../domain/usecases/delete_credential_usecase.dart';
import '../../domain/usecases/retrieve_credential_usecase.dart';
import '../../domain/usecases/store_credential_usecase.dart';
import 'biometric_state.dart';

class BiometricViewModel extends StateNotifier<BiometricState> {
  final CheckBiometricAvailableUseCase _checkBiometricAvailableUseCase;
  final CheckBiometricEnabledUseCase _checkBiometricEnabledUseCase;
  final StoreBiometricCredentialUseCase _storeBiometricCredentialUseCase;
  final RetrieveBiometricCredentialUseCase _retrieveBiometricCredentialUseCase;
  final DeleteBiometricCredentialUseCase _deleteBiometricCredentialUseCase;
  final Ref
      _ref; // Remove this line if `_ref` is not used anywhere in the code.

  BiometricViewModel(
    this._checkBiometricAvailableUseCase,
    this._checkBiometricEnabledUseCase,
    this._storeBiometricCredentialUseCase,
    this._retrieveBiometricCredentialUseCase,
    this._deleteBiometricCredentialUseCase,
    this._ref,
  ) : super(const BiometricState()) {
    _initialize();
  }

  Future<void> _initialize() async {
    state = state.copyWith(status: BiometricStatus.loading);
    try {
      final isAvailable = await _checkBiometricAvailableUseCase.execute();
      final isEnabled = await _checkBiometricEnabledUseCase.execute();

      state = state.copyWith(
          status: BiometricStatus.initial,
          isAvailable: isAvailable,
          isEnabled: isEnabled);
    } catch (e) {
      state = state.copyWith(
        status: BiometricStatus.error,
        errorMessage: 'Failed to initialize biometric: ${e.toString()}',
      );
    }
  }

  /// Check if biometric is available
  Future<bool> checkBiometricAvailable() async {
    state = state.copyWith(status: BiometricStatus.loading);

    try {
      final isAvailable = await _checkBiometricAvailableUseCase.execute();

      state = state.copyWith(
        status: isAvailable
            ? BiometricStatus.available
            : BiometricStatus.unavailable,
        isAvailable: isAvailable,
      );

      return isAvailable;
    } catch (e) {
      // Debugger: Exception caught in checkBiometricAvailable
      assert(() {
        print(
            '🥶 Debug: Exception in checkBiometricAvailable: ${e.toString()}');
        return true;
      }());

      state = state.copyWith(
        status: BiometricStatus.error,
        errorMessage: 'Failed to check biometric availability: ${e.toString()}',
      );
      return false;
    }
  }

  /// Check if biometric is enabled
  Future<bool> checkBiometricEnabled() async {
    state = state.copyWith(status: BiometricStatus.loading);

    try {
      final isEnabled = await _checkBiometricEnabledUseCase.execute();

      print('Biometric enabled: $isEnabled');

      state = state.copyWith(
        status: isEnabled ? BiometricStatus.enabled : BiometricStatus.disabled,
        isEnabled: isEnabled,
      );

      print('Biometric enabled : $isEnabled');

      return isEnabled;
    } catch (e) {
      state = state.copyWith(
        status: BiometricStatus.error,
        errorMessage: 'Failed to check biometric status: ${e.toString()}',
      );
      return false;
    }
  }

  /// Store credential with biometric
  Future<bool> storeCredential(String username, String password) async {
    state = state.copyWith(status: BiometricStatus.loading);

    try {
      // Debugger: Start of storeCredential method
      assert(() {
        print('Debug: Starting storeCredential with username: $username');
        return true;
      }());

      // Check if biometric is available
      final isAvailable = await _checkBiometricAvailableUseCase.execute();
      if (!isAvailable) {
        state = state.copyWith(
          status: BiometricStatus.unavailable,
          isAvailable: false,
        );

        // Debugger: Biometric unavailable
        assert(() {
          print('Debug: Biometric is unavailable');
          return true;
        }());

        return false;
      }

      // Store credential
      final credential = BiometricCredentialEntity(
        username: username,
        password: password,
      );

      final result = await _storeBiometricCredentialUseCase.execute(credential);

      state = state.copyWith(
        status: result ? BiometricStatus.enabled : BiometricStatus.error,
        isEnabled: result,
        errorMessage: result ? null : 'Failed to store credential',
      );

      // Debugger: Credential storage result
      assert(() {
        print('Debug: Credential storage result: $result');
        return true;
      }());

      return result;
    } catch (e) {
      state = state.copyWith(
        status: BiometricStatus.error,
        errorMessage: 'Failed to store credential: ${e.toString()}',
      );

      // Debugger: Exception caught
      assert(() {
        print('Debug: Exception in storeCredential: ${e.toString()}');
        return true;
      }());

      return false;
    }
  }

  /// Retrieve credential with biometric
  Future<BiometricCredentialEntity?> retrieveCredential() async {
    print("Retrieving biometric credential");
    state = state.copyWith(status: BiometricStatus.loading);

    try {
      final credential = await _retrieveBiometricCredentialUseCase.execute();

      state = state.copyWith(
        status: credential != null
            ? BiometricStatus.authenticated
            : BiometricStatus.unauthenticated,
      );

      return credential;
    } catch (e) {
      state = state.copyWith(
        status: BiometricStatus.error,
        errorMessage: 'Failed to retrieve credential: ${e.toString()}',
      );
      return null;
    }
  }

  void resetBiometricState() {
    state = state.copyWith(
      isAvailable: false,
      isEnabled: false,
      status: BiometricStatus.initial,
      errorMessage: null,
    );
  }

  /// Delete credential
  Future<bool> deleteCredential() async {
    state = state.copyWith(status: BiometricStatus.loading);

    try {
      final result = await _deleteBiometricCredentialUseCase.execute();

      state = state.copyWith(
        status: result ? BiometricStatus.disabled : BiometricStatus.error,
        isEnabled: !result,
        errorMessage: result ? null : 'Failed to delete credential',
      );

      return result;
    } catch (e) {
      state = state.copyWith(
        status: BiometricStatus.error,
        errorMessage: 'Failed to delete credential: ${e.toString()}',
      );

      return false;
    }
  }

  Future<bool> authenticateUserWithBiometrics(BuildContext context) async {
    state = state.copyWith(status: BiometricStatus.loading);

    try {
      final LocalAuthentication auth = LocalAuthentication();

      final bool canAuthenticateWithBiometrics = await auth.canCheckBiometrics;

      if (!canAuthenticateWithBiometrics) {
        state = state.copyWith(
          status: BiometricStatus.unavailable,
          isAvailable: false,
          errorMessage: 'Biometric authentication is not available',
        );

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Biometric authentication is not available')),
        );

        return false;
      }

      final bool didAuthenticate = await auth.authenticate(
        localizedReason: 'Please authenticate to continue to emSigner app',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );

      if (didAuthenticate) {
        state = state.copyWith(
          status: BiometricStatus.authenticated,
        );

        return true;
      } else {
        state = state.copyWith(
          status: BiometricStatus.unauthenticated,
          errorMessage: 'Biometric authentication failed',
        );

        return false;
      }
    } on PlatformException catch (e) {
      state = state.copyWith(
        status: BiometricStatus.error,
        errorMessage: 'Authentication: ${e.message}',
      );

      print("Authentication error: ${e.message}");
      // ScaffoldMessenger.of(context).showSnackBar(
      //   SnackBar(content: Text('Authentication: ${e.message}')),
      // );

      return false;
    } catch (e) {
      state = state.copyWith(
        status: BiometricStatus.error,
        errorMessage: 'An unexpected error occurred',
      );

      print("Unexpected error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('An unexpected error occurred')),
      );
    }
    return false;
  }
}
