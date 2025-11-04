import '../entities/biometric_credential_entity.dart';
import '../repositories/biometric_repository.dart';

class RetrieveBiometricCredentialUseCase {
  final BiometricRepository repository;

  RetrieveBiometricCredentialUseCase(this.repository);

  Future<BiometricCredentialEntity?> execute() async {
    return await repository.retrieveBiometricCredential();
  }
}
