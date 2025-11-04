import '../entities/biometric_credential_entity.dart';
import '../repositories/biometric_repository.dart';

class StoreBiometricCredentialUseCase {
  final BiometricRepository repository;

  StoreBiometricCredentialUseCase(this.repository);

  Future<bool> execute(BiometricCredentialEntity credential) async {
    return await repository.storeBiometricCredential(credential);
  }
}
