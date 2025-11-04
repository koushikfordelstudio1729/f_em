import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class EmailInputSectionWidget extends StatelessWidget {
  final String email;
  final Function(String) onEmailChanged;

  const EmailInputSectionWidget({
    super.key,
    required this.email,
    required this.onEmailChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(
          text: 'Email ID*',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        EmailTextFieldWidget(
          initialText: email,
          hasClearTextButton: true,
          onTextChanged: onEmailChanged,
        ),
      ],
    );
  }
}
