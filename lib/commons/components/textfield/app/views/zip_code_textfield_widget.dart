import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';

class ZipCodeTextfieldWidget extends StatelessWidget {
  final String initialText;
  final bool hasClearTextButton;
  final ValueChanged<String> onTextChanged;
  final String? hintText;

  const ZipCodeTextfieldWidget({
    super.key,
    this.initialText = '',
    this.hasClearTextButton = true,
    required this.onTextChanged,
    this.hintText = 'Enter zip code',
  });

  @override
  Widget build(BuildContext context) {
    return NumericTextfieldWidget(
      initialText: initialText,
      hintText: hintText,
      onTextChanged: onTextChanged,
      inputFormatters: [
        LengthLimitingTextInputFormatter(6),
        FilteringTextInputFormatter.digitsOnly,
      ],
      hasClearTextButton: hasClearTextButton,
      isDecimalAllowed: false,
    );
  }
}
