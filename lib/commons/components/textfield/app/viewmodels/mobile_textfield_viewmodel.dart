import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';

class MobileTextFieldViewModel extends BaseTextFieldViewModel {
  MobileTextFieldViewModel(super.initialState);

  @override
  List<ValidationMessage> validateText(TextFieldEntity state) {
    if (state.isDirty) {
      return MobileValidator.validate(state.text);
    }
    return [];
  }

  @override
  bool isValid(String text) {
    return MobileValidator.isValid(text);
  }
}
