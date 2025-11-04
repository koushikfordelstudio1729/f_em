import '../../domain/repositories/password_verification_repository.dart';
import '../datasources/password_verification_datasource.dart';

class PasswordVerificationRepositoryImpl
    implements PasswordVerificationRepository {
  final PasswordVerificationDatasource datasource;

  PasswordVerificationRepositoryImpl(this.datasource);

  @override
  Future<bool> verifyPassword(String email, String password) {
    return datasource.verifyPassword(email, password);
  }
}
