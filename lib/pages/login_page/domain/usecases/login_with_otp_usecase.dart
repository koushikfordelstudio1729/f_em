import 'package:em_signer_flutter/commons/data/models/login_response.dart';
import 'package:em_signer_flutter/pages/login_page/domain/repositories/login_repository.dart';

class LoginWithOtpUsecase {
  final LoginRepository _repository;

  LoginWithOtpUsecase(this._repository);

  Future<LoginResponse> call(String email, String otp) async {
    return await _repository.validateOtp(email, otp);
  }
}
