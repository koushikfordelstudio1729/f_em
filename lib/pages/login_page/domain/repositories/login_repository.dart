import 'package:em_signer_flutter/commons/data/models/login_response.dart';
import 'package:em_signer_flutter/commons/domain/entities/login_modes_entity.dart';
import 'package:em_signer_flutter/pages/login_page/domain/entities/change_password_response.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_settings_entity.dart';

import '../entities/login_with_mobile_otp_entity.dart';

abstract class LoginRepository {
  Future<LoginResponse> logintoAccount(String email, String password);
  Future<LoginResponse> validateOtp(String email, String otp);

  Future<LoginModesEntity> getLoginModes(String? email, String? selectedRegion);

  Future<LoginResponse> loginWithGoogleOAuth(String? accessToken);
  Future<LoginResponse> loginWithMicrosoftOAuth(String? accessToken);
  Future<ChangePasswordResponse> changePasswordWhileLogin(
      String emailId, String currentPassword, String newPassword);

  Future<bool> forgotPassword(String emailId);
  Future<LoginWithMobileOTPEntity> loginWithMobileOtp(String emailId);

  Future<ChangePasswordSettingsEntity> fetchChangePwdSettings(String email);
  Future<LoginResponse> loginWithSubscriberIDP(String idpAccessToken);
}
