import '../repositories/biometric_repository.dart';

class CheckBiometricEnabledUseCase {
  final BiometricRepository repository;

  CheckBiometricEnabledUseCase(this.repository);

  Future<bool> execute() async {
    return await repository.isBiometricEnabled();
  }
}
