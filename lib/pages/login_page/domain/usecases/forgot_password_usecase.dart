import 'package:em_signer_flutter/pages/login_page/domain/repositories/login_repository.dart';

class ForgotPasswordUsecase {
  final LoginRepository _repository;

  ForgotPasswordUsecase(this._repository);

  Future<bool> call(String emailId) async {
    return await _repository.forgotPassword(emailId);
  }
}
