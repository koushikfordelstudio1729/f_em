import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/email_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'base_textfield_widget.dart';

class EmailTextFieldWidget extends BaseTextfieldWidget {
  final String initialText;
  final bool hasClearTextButton;
  final String? leadingIconPath;
  final String? trailingIconPath;

  const EmailTextFieldWidget({
    Key? key,
    this.initialText = '',
    this.hasClearTextButton = false,
    this.leadingIconPath,
    this.trailingIconPath,
    // forward enable/readOnly/error
    bool enabled = true,
    bool readOnly = false,
    bool hasError = false,
    // your hint & onTextChanged
    String? hintText,
    required ValueChanged<String> onTextChanged,
    // NEW: optional callbacks
    ValueChanged<String>? onBlurred,
    ValueChanged<String>? onFocused,
    ValueChanged<String>? onSubmitted,
    FocusNode? focusNode,
  }) : super(
          key: key,
          hintText: hintText ?? 'e.g. name@example.com',
          onTextChanged: onTextChanged,
          onBlurred: onBlurred,
          onFocused: onFocused,
          onSubmitted: onSubmitted,
          focusNode: focusNode,
          enabled: enabled,
          readOnly: readOnly,
          hasError: hasError,
        );

  @override
  EmailTextFieldWidgetState createState() => EmailTextFieldWidgetState();
}

class EmailTextFieldWidgetState
    extends BaseTextfieldWidgetState<EmailTextFieldWidget> {
  @override
  BaseTextFieldViewModel createViewModel() {
    return EmailTextFieldViewModel(
      TextFieldEntity(
        text: widget.initialText,
        hasClearTextButton: widget.hasClearTextButton,
        leadingIconPath: widget.leadingIconPath,
        trailingIconPath: widget.trailingIconPath,
        keyboardType: TextInputType.emailAddress,
        hasError: widget.hasError,
        inputFormatters: [
          FilteringTextInputFormatter.deny(RegExp(r'\s')),
          LengthLimitingTextInputFormatter(200),
        ],
      ),
    );
  }
}
