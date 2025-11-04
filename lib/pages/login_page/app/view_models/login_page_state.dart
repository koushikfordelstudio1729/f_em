import 'package:em_signer_flutter/commons/domain/entities/login_entity.dart';
import 'package:em_signer_flutter/pages/login_page/domain/entities/change_password_entity.dart';

class LoginPageState {
  final LoginEntity loginEntity;
  final bool isLoading;
  final bool isPasswordFieldVisible;
  final bool isOtpFieldVisible; // New field
  final String? otp;
  final ChangePasswordEntity? changePasswordWhileLoginEntity;

  LoginPageState({
    LoginEntity? loginEntity,
    this.isLoading = false,
    this.isPasswordFieldVisible = false,
    this.isOtpFieldVisible = false, // Initialize new field
    this.otp,
    this.changePasswordWhileLoginEntity,
  }) : loginEntity = loginEntity ?? LoginEntity();

  LoginPageState copyWith({
    LoginEntity? loginEntity,
    bool? isLoading,
    bool? isPasswordFieldVisible,
    bool? isOtpFieldVisible, // Add to copyWith
    String? otp,
    ChangePasswordEntity? changePasswordWhileLoginEntity,
  }) {
    return LoginPageState(
      loginEntity: loginEntity ?? this.loginEntity,
      isLoading: isLoading ?? this.isLoading,
      isPasswordFieldVisible:
          isPasswordFieldVisible ?? this.isPasswordFieldVisible,
      changePasswordWhileLoginEntity:
          changePasswordWhileLoginEntity ?? this.changePasswordWhileLoginEntity,
      isOtpFieldVisible: isOtpFieldVisible ?? this.isOtpFieldVisible,
      otp: otp ?? this.otp,
    );
  }

  @override
  String toString() {
    return 'LoginPageState( loginentity $loginEntity, isLoading $isLoading ,  changePasswordWhileLoginEntity $changePasswordWhileLoginEntity )';
  }
}
