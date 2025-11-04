import '../repositories/password_verification_repository.dart';

class VerifyPasswordUseCase {
  final PasswordVerificationRepository repository;

  VerifyPasswordUseCase(this.repository);

  Future<bool> execute(String email, String password) {
    return repository.verifyPassword(email, password);
  }
}
