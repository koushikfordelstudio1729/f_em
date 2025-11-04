import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/services/location_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/foundation.dart';

class LocationInitNotifier extends StateNotifier<bool>
    with ResettableNotifier<bool> {
  final LocationService _locationService;
  final Ref _ref;
  bool _mounted = true;

  LocationInitNotifier(this._locationService, this._ref) : super(false) {
    _initializePermission();
  }

  @override
  void dispose() {
    _mounted = false;
    super.dispose();
  }

  void _checkMounted() {
    if (!_mounted) {
      throw StateError(
          'Tried to use LocationInitNotifier after `dispose` was called. Consider checking `mounted`.');
    }
  }

  Future<void> _initializePermission() async {
    try {
      // Only request permission on startup if user has geofences configured
      final authState = _ref.read(authProvider);
      final hasGeofences = (authState.user?.geofencingDetails ?? []).isNotEmpty;

      // If no geofences are configured, just set state to true (permission not needed)
      if (!hasGeofences) {
        if (!_mounted) return;
        state = true;
        return;
      }

      // Otherwise, proceed with permission check
      final permissionStatus =
          await _locationService.checkAndRequestPermission();
      if (!_mounted) return;
      state = permissionStatus;
    } catch (e) {
      print('Error initializing location permission: $e');
      if (!_mounted) return;
      state = false;
    }
  }

  Future<void> requestPermission() async {
    _checkMounted();
    try {
      final permissionStatus =
          await _locationService.checkAndRequestPermission();
      if (!_mounted) return;
      state = permissionStatus;
    } catch (e) {
      print('Error requesting location permission: $e');
      if (!_mounted) return;
      state = false;
    }
  }

  @override
  void reset() {
    _checkMounted();
    state = false;
  }
}
