import '../entities/biometric_credential_entity.dart';

abstract class BiometricRepository {
  /// Check if biometric authentication is available on the device
  Future<bool> isBiometricAvailable();

  /// Check if biometric authentication is enabled for the user
  Future<bool> isBiometricEnabled();

  /// Store user credentials using biometric authentication
  Future<bool> storeBiometricCredential(BiometricCredentialEntity credential);

  /// Retrieve user credentials using biometric authentication
  Future<BiometricCredentialEntity?> retrieveBiometricCredential();

  /// Delete stored biometric credentials
  Future<bool> deleteBiometricCredential();
}
