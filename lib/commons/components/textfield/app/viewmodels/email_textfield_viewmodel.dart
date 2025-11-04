import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';

class EmailTextFieldViewModel extends BaseTextFieldViewModel {
  EmailTextFieldViewModel(super.initialState);

  @override
  List<ValidationMessage> validateText(TextFieldEntity state) {
    print(
        'EmailTextFieldViewModel - isDirty: ${state.isDirty}, text: ${state.text}');

    // Validate only if the field is dirty
    if (state.isDirty) {
      return EmailValidator.validate(state.text);
    }
    return [];
  }

  @override
  bool isValid(String text) {
    return EmailValidator.validate(text).isEmpty;
  }
}
