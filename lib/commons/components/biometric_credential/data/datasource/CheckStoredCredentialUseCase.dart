import 'package:em_signer_flutter/commons/components/biometric_credential/domain/repositories/biometric_repository.dart';

class CheckStoredCredentialUseCase {
  final BiometricRepository repository;

  CheckStoredCredentialUseCase(this.repository);

  Future<bool> execute() {
    return repository.isBiometricEnabled();
  }
}
