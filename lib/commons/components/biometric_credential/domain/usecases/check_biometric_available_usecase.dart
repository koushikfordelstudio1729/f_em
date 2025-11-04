import '../repositories/biometric_repository.dart';

class CheckBiometricAvailableUseCase {
  final BiometricRepository repository;

  CheckBiometricAvailableUseCase(this.repository);

  Future<bool> execute() async {
    return await repository.isBiometricAvailable();
  }
}
