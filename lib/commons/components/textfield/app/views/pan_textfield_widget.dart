import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/pan_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'base_textfield_widget.dart';

class PanTextFieldWidget extends BaseTextfieldWidget {
  final String initialText;
  final bool hasClearTextButton;
  final String? leadingIconPath;
  final String? trailingIconPath;

  const PanTextFieldWidget({
    super.key,
    this.initialText = '',
    this.hasClearTextButton = false,
    this.leadingIconPath,
    this.trailingIconPath,
    bool enabled = true,
    bool readOnly = false,
    bool hasError = false,
    String? hintText,
    required ValueChanged<String> onTextChanged,
    ValueChanged<String>? onBlurred,
    ValueChanged<String>? onFocused,
    ValueChanged<String>? onSubmitted,
    FocusNode? focusNode,
  }) : super(
          hintText: hintText ?? 'e.g. ABCDE1234F',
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
  PanTextFieldWidgetState createState() => PanTextFieldWidgetState();
}

class PanTextFieldWidgetState
    extends BaseTextfieldWidgetState<PanTextFieldWidget> {
  @override
  BaseTextFieldViewModel createViewModel() {
    return PanTextFieldViewModel(
      TextFieldEntity(
        text: widget.initialText,
        hasClearTextButton: widget.hasClearTextButton,
        leadingIconPath: widget.leadingIconPath,
        trailingIconPath: widget.trailingIconPath,
        keyboardType: TextInputType.visiblePassword,
        hasError: widget.hasError,
        textCapitalization: TextCapitalization.characters,
        isAllowedSpaces: false, // Ensure spaces are not allowed
        inputFormatters: [
          // Allow both uppercase and lowercase letters, then convert to uppercase
          FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9]')),
          LengthLimitingTextInputFormatter(10),
          // Custom formatter to ensure uppercase conversion
          TextInputFormatter.withFunction((oldValue, newValue) {
            return newValue.copyWith(
              text: newValue.text.toUpperCase(),
              selection: newValue.selection,
            );
          }),
        ],
      ),
    );
  }
}
