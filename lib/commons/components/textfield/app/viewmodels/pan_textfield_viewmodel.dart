import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/pan_validator.dart';

class PanTextFieldViewModel extends BaseTextFieldViewModel {
  PanTextFieldViewModel(super.initialState);

  @override
  List<ValidationMessage> validateText(TextFieldEntity state) {
    // Always validate if dirty, regardless of text length
    if (state.isDirty) {
      return PanValidator.validate(state.text);
    }
    return [];
  }

  @override
  bool isValid(String text) {
    // PAN is valid only if it matches the complete pattern
    return PanValidator.isValid(text);
  }

}
