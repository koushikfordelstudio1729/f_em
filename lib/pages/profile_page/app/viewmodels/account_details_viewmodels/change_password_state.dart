
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_settings_entity.dart';


class ChangePasswordState {
   
  final bool isLoading;
  final String currentPassword;
  final String newPassword;
  final String confirmPassword;
  final bool isvalidNewpassword;
  ChangePasswordSettingsEntity? passwordSettingsEntity;
  List<ValidationMessage> validationMessages;
  //List<ValidationMessage> isValidCPMessages;


  ChangePasswordState({
    this.isvalidNewpassword =false,
    this.isLoading = false,
    required this.passwordSettingsEntity,
    required this.validationMessages,
    required this.currentPassword, 
    required this.newPassword, 
    required this.confirmPassword, 
    required bool isformvalid} );

   bool get isFormValid => currentPassword.isNotEmpty && newPassword.isNotEmpty && confirmPassword.isNotEmpty&&newPassword==confirmPassword&&isvalidNewpassword;
   

  ChangePasswordState copyWith({
    bool? isvalidNewpassword,
    bool? isFormValid,
    bool? isLoading,
    String? currentPassword,
    String? newPassword,
    String? confirmPassword,
    List<ValidationMessage>? validationMessages,
    ChangePasswordSettingsEntity? passwordSettingsEntity
    }
  )
  {
    return ChangePasswordState(
      passwordSettingsEntity: passwordSettingsEntity??this.passwordSettingsEntity,
     isvalidNewpassword: isvalidNewpassword??this.isvalidNewpassword,
      isformvalid:isFormValid??this.isFormValid,
      isLoading:isLoading??this.isLoading,
      newPassword: newPassword??this.newPassword,
      currentPassword: currentPassword??this.currentPassword,
      confirmPassword: confirmPassword??this.confirmPassword,
      validationMessages: validationMessages??this.validationMessages
      );
     
  }

  @override
  String toString() {
    return 'Changepasser(current: $currentPassword, confrimpassword: $confirmPassword, isformvalid: $isFormValid,isnewpasworvalid:$isvalidNewpassword)';
  }

}