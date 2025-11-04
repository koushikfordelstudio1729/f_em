import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';

class AlphabeticTextfieldViewmodel extends BaseTextFieldViewModel {
  AlphabeticTextfieldViewmodel(super.initialState);

  @override
  bool isValid(String text) {
    if (text.isEmpty) {
      return false;
    }
    return true;
  }
}
