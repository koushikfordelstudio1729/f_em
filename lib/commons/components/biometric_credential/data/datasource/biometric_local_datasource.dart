import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/biometric_credential_model.dart';

abstract class BiometricLocalDataSource {
  Future<bool> isBiometricAvailable();
  Future<bool> isBiometricEnabled();
  Future<bool> authenticateWithBiometric();
  Future<bool> storeCredential(BiometricCredentialModel credential);
  Future<BiometricCredentialModel?> retrieveCredential();
  Future<bool> deleteCredential();
}

class BiometricLocalDataSourceImpl implements BiometricLocalDataSource {
  final LocalAuthentication _localAuth;
  static const String _biometricEnabledKey = 'isBiometricEnabled';

  BiometricLocalDataSourceImpl({
    required LocalAuthentication localAuth,
  }) : _localAuth = localAuth;

  @override
  Future<bool> isBiometricAvailable() async {
    try {
      final canCheckBiometrics = await _localAuth.canCheckBiometrics;
      if (!canCheckBiometrics) return false;
      final availableBiometrics = await _localAuth.getAvailableBiometrics();
      return availableBiometrics.isNotEmpty;
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<bool> isBiometricEnabled() async {
    final box = Hive.box('settings');
    return box.get(_biometricEnabledKey, defaultValue: false) as bool;
  }

  @override
  Future<bool> authenticateWithBiometric() async {
    try {
      return await _localAuth.authenticate(
        localizedReason: 'Authenticate to access your account',
        options: const AuthenticationOptions(
          stickyAuth: true,
          biometricOnly: true,
        ),
      );
    } on PlatformException {
      return false;
    }
  }

  @override
  Future<bool> storeCredential(BiometricCredentialModel credential) async {
    try {
      final box = Hive.box('settings');
      await box.put(_biometricEnabledKey, true);
      return true;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<BiometricCredentialModel?> retrieveCredential() async {
    final didAuth = await authenticateWithBiometric();
    if (!didAuth) return null;
    // credential storage removed; nothing to return
    return null;
  }

  @override
  Future<bool> deleteCredential() async {
    try {
      final didAuth = await authenticateWithBiometric();
      if (!didAuth) return false;
      final box = Hive.box('settings');
      await box.put(_biometricEnabledKey, false);
      return true;
    } catch (_) {
      return false;
    }
  }
}
