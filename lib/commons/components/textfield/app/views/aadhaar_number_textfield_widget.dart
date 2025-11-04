import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/base_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class AadhaarNumberTextFieldWidget extends BaseTextfieldWidget {
  final String initialText;
  final bool hasClearTextButton;
  final String? hint;
  final String? leadingIconPath;
  final double? leadingIconSize;
  final ValueChanged<String> onChanged;

  const AadhaarNumberTextFieldWidget({
    super.key,
    required this.onChanged,
    this.initialText = '',
    this.hasClearTextButton = false,
    this.hint,
    this.leadingIconPath,
    this.leadingIconSize,
  }) : super(
          hintText: hint ?? 'Enter 12 digit number here',
          onTextChanged: onChanged,
        );

  @override
  BaseTextfieldWidgetState<BaseTextfieldWidget> createState() =>
      _AadhaarNumberTextFieldWidgetState();
}

class _AadhaarNumberTextFieldWidgetState
    extends BaseTextfieldWidgetState<AadhaarNumberTextFieldWidget> {
  @override
  BaseTextFieldViewModel createViewModel() {
    return BaseTextFieldViewModel(
      TextFieldEntity(
        text: widget.initialText,
        hasClearTextButton: widget.hasClearTextButton,
        leadingIconPath: widget.leadingIconPath,
        leadingIconSize: widget.leadingIconSize,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(12),
        ],
        textCapitalization: TextCapitalization.none,
      ),
    );
  }

  @override
  void onTextChanged(String value) {
    widget.onChanged(value);
  }

  @override
  Widget? buildLeadingIcon(TextFieldEntity state) {
    if (state.leadingIconPath == null) return null;
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 16.0, end: 8.0),
      child: SvgPicture.asset(
        state.leadingIconPath!,
        width: state.leadingIconSize,
      ),
    );
  }
}
