import '../entities/login_with_mobile_otp_entity.dart';
import '../repositories/login_repository.dart';

class LoginWithMobileOtpUsecase {
  final LoginRepository _repository;

  LoginWithMobileOtpUsecase(this._repository);

  Future<LoginWithMobileOTPEntity> call(String emailId) async{
    return await _repository.loginWithMobileOtp(emailId);
  }

  
}