import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/password_validator.dart';

class ChangePasswordTextfeildViewmodel extends BaseTextFieldViewModel {
  final bool showVisibilityToggle;
  final bool? isConfirmPassword ;
  final bool? isCurrentPassword  ;
  static List<ValidationMessage>? currentPwdvalidationMessages =[];
  static List<ValidationMessage>? validationMessages =[];
  //static ChangePasswordTextfeildViewmodel? _newPasswordVM;
  ChangePasswordTextfeildViewmodel(super.initialState,  
      {this.showVisibilityToggle = true,
       this.isConfirmPassword,
       this.isCurrentPassword,
      });
    
  @override
  List<ValidationMessage> validateText(TextFieldEntity state) {
     if((isCurrentPassword??false)&&state.text.isNotEmpty)
    {
      
      return currentPwdvalidationMessages??[];
      
    }
    else if((isConfirmPassword??false)&&state.text.isNotEmpty)
    {
  
      return validationMessages??[];
      
    }
    else{
      return [];
    }
  
   
  }

  @override
  bool isValid(String text) {
    return PasswordValidator.isValid(text);
  }
 
    


}