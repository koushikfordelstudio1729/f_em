import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class EnvelopeDetailsForm extends StatelessWidget {
  final String initialEnvelopeName;
  final String initialReferenceNumber;
  final Function(String) onEnvelopeNameChanged;
  final Function(String) onReferenceNumberChanged;

  const   EnvelopeDetailsForm({
    super.key,
    required this.initialEnvelopeName,
    required this.initialReferenceNumber,
    required this.onEnvelopeNameChanged,
    required this.onReferenceNumberChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: 'Envelope name'),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: initialEnvelopeName,
          hintText: 'Eg: Warehouse agreement',
          onTextChanged: onEnvelopeNameChanged,
          isAllowedSpaces: true,
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9][\s\.]*')),
            LengthLimitingTextInputFormatter(50),
          ],
        ),
        const SizedBox(height: 20),
        B3Medium(text: 'Reference number (optional)'),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: initialReferenceNumber,
          hintText: 'Eg: 098 5678 1239',
          onTextChanged: onReferenceNumberChanged,
          isAllowedSpaces: false,
        ),
      ],
    );
  }
}
