abstract class PasswordVerificationRepository {
  Future<bool> verifyPassword(String email, String password);
}
