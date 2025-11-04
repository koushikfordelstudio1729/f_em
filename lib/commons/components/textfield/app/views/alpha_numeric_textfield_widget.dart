import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/alpha_numeric_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/base_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AlphaNumericTextfieldWidget extends BaseTextfieldWidget {
  final String initialText;
  final bool hasClearTextButton;
  final String? leadingIconPath;
  final double? leadingIconSize;
  final String? trailingIconPath;
  final bool isAllowedSpaces;
  final List<TextInputFormatter>? inputFormatters;
  final bool? isCapitals;
  final TextCapitalization textCapitalization;

  const AlphaNumericTextfieldWidget({
    super.key,
    this.initialText = '',
    this.hasClearTextButton = false,
    this.leadingIconPath,
    this.leadingIconSize,
    this.trailingIconPath,
    this.isAllowedSpaces = true,
    String? hintText,
    super.enabled,
    super.readOnly,
    super.focusNode,
    required super.onTextChanged,
    this.inputFormatters,
    this.isCapitals = false,
    this.textCapitalization = TextCapitalization.none,
  }) : super(
          hintText: hintText ?? '',
        );

  @override
  AlphaNumericTextfieldWidgetState createState() =>
      AlphaNumericTextfieldWidgetState();
}

class AlphaNumericTextfieldWidgetState
    extends BaseTextfieldWidgetState<AlphaNumericTextfieldWidget> {
  @override
  BaseTextFieldViewModel createViewModel() {
    return AlphaNumericTextfieldViewmodel(
      TextFieldEntity(
        text: widget.initialText,
        hasClearTextButton: widget.hasClearTextButton,
        leadingIconPath: widget.leadingIconPath,
        trailingIconPath: widget.trailingIconPath,
        leadingIconSize: widget.leadingIconSize,
        isAllowedSpaces: widget.isAllowedSpaces,
        textCapitalization: widget.textCapitalization,
        inputFormatters: widget.inputFormatters ??
            [
              FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9][\s]*')),
              LengthLimitingTextInputFormatter(50),
            ],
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
      ),
    );
  }
}
