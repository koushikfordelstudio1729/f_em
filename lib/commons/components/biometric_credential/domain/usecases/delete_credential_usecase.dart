import '../repositories/biometric_repository.dart';

class DeleteBiometricCredentialUseCase {
  final BiometricRepository repository;

  DeleteBiometricCredentialUseCase(this.repository);

  Future<bool> execute() async {
    return await repository.deleteBiometricCredential();
  }
}
