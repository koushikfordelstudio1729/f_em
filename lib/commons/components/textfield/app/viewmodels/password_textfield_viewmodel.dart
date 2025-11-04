import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/password_validator.dart';


class PasswordTextFieldViewModel extends BaseTextFieldViewModel {
  final bool showVisibilityToggle;
  final bool enableValidation;

  PasswordTextFieldViewModel(
    super.initialState, {
    this.showVisibilityToggle = true,
    this.enableValidation = true,
  });

  @override
  List<ValidationMessage> validateText(TextFieldEntity state) {
    if (!enableValidation) return [];
    return PasswordValidator.validate(state.text);
  }

  @override
  bool isValid(String text) {
    if (!enableValidation) return true;
    return PasswordValidator.isValid(text);
  }
}
