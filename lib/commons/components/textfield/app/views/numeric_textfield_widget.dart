import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/numeric_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/base_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class NumericTextfieldWidget extends BaseTextfieldWidget {
  final String initialText;
  final bool hasClearTextButton;
  final String? leadingIconPath;
  final double? leadingIconSize;
  final String? trailingIconPath;
  final bool isDecimalAllowed;
  final bool? obscureText;
  final List<TextInputFormatter>? inputFormatters;

  const NumericTextfieldWidget({
    super.key,
    this.initialText = '',
    this.hasClearTextButton = false,
    this.leadingIconPath,
    this.leadingIconSize,
    this.trailingIconPath,
    String? hintText,
    super.enabled,
    super.readOnly,
    this.obscureText = false,
    super.focusNode,
    required super.onTextChanged,
    this.isDecimalAllowed = false,
    this.inputFormatters,
  }) : super(
          hintText: hintText ?? '',
        );

  @override
  NumericTextfieldWidgetState createState() => NumericTextfieldWidgetState();
}

class NumericTextfieldWidgetState
    extends BaseTextfieldWidgetState<NumericTextfieldWidget> {
  @override
  BaseTextFieldViewModel createViewModel() {
    return NumericTextfieldViewmodel(
      TextFieldEntity(
        text: widget.initialText,
        obscureText: widget.obscureText!,
        hasClearTextButton: widget.hasClearTextButton,
        leadingIconPath: widget.leadingIconPath,
        trailingIconPath: widget.trailingIconPath,
        leadingIconSize: widget.leadingIconSize,
        inputFormatters: widget.inputFormatters ??
            [
              LengthLimitingTextInputFormatter(200),
              FilteringTextInputFormatter.allow(
                  RegExp(widget.isDecimalAllowed ? r'[0-9]|\.' : r'[0-9\s]'))
            ],
        keyboardType: TextInputType.number,
      ),
    );
  }

  @override
  Widget? buildLeadingIcon(TextFieldEntity state) {
    if (state.leadingIconPath == null) return null;

    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 16.0, end: 8.0),
      child: SvgPicture.asset(
        state.leadingIconPath!,
        width: state.leadingIconSize,
        height: state.leadingIconSize,
      ),
    );
  }

  @override
  Widget? buildTrailingIcon(TextFieldEntity state) {
    if (state.trailingIconPath == null) return null;

    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 8.0, end: 16.0),
      child: SvgPicture.asset(
        state.trailingIconPath!,
        width: 16,
        height: 16,
      ),
    );
  }
}
