import '../../../../commons/components/textfield/domain/entities/validation_message_entity.dart';
import '../../../profile_page/domain/entities/change_password_settings_entity.dart';

class ChangeWhileLoginpasswordState {

  final String email;
  final String newPassword;
  final String confirmPassword;
  final bool isvalidNewpassword;
  ChangePasswordSettingsEntity? passwordSettingsEntity;
  List<ValidationMessage> validationMessages;
  final bool isLoading;

  bool get isFormValid => newPassword.isNotEmpty && confirmPassword.isNotEmpty && newPassword==confirmPassword;

  ChangeWhileLoginpasswordState({
    required this.email,
    required this.newPassword,
    required this.confirmPassword,
    required this.isvalidNewpassword,
    this.passwordSettingsEntity,
    required this.validationMessages,
    required this.isLoading,
  });

  ChangeWhileLoginpasswordState copyWith({
    String? email,
    String? newPassword,
    String? confirmPassword,
    bool? isvalidNewpassword,
    ChangePasswordSettingsEntity? passwordSettingsEntity,
    List<ValidationMessage>? validationMessages,
    bool? isFormValid,
    bool? isLoading,

  }) {
    return ChangeWhileLoginpasswordState(
      confirmPassword: confirmPassword ?? this.confirmPassword,
      email: email ?? this.email,
      isvalidNewpassword: isvalidNewpassword ?? this.isvalidNewpassword,
      newPassword: newPassword ?? this.newPassword,
      passwordSettingsEntity: passwordSettingsEntity ?? this.passwordSettingsEntity,
      validationMessages: validationMessages ?? this.validationMessages,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  String toString(){
    return 'ChangePassword(newPassword: $newPassword, confirmPassword: $confirmPassword, isFormValid: $isFormValid, isvalidNewpassword: $isvalidNewpassword)';
  }


}