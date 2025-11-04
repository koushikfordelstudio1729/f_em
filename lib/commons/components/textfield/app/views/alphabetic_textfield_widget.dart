import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/alphabetic_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/base_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class AlphabeticTextfieldWidget extends BaseTextfieldWidget {
  final String initialText;
  final bool hasClearTextButton;
  final String? leadingIconPath;
  final double? leadingIconSize;
  final String? trailingIconPath;

  const AlphabeticTextfieldWidget({
    super.key,
    required super.onTextChanged,
    this.initialText = '',
    this.hasClearTextButton = false,
    this.leadingIconPath,
    this.leadingIconSize,
    this.trailingIconPath,
    String? hintText,
    super.enabled,
    super.readOnly,
    super.focusNode,
  }) : super(
          hintText: hintText ?? '',
        );

  @override
  AlphabeticTextfieldWidgetState createState() =>
      AlphabeticTextfieldWidgetState();
}

class AlphabeticTextfieldWidgetState
    extends BaseTextfieldWidgetState<AlphabeticTextfieldWidget> {
  @override
  BaseTextFieldViewModel createViewModel() {
    return AlphabeticTextfieldViewmodel(
      TextFieldEntity(
        text: widget.initialText,
        hasClearTextButton: widget.hasClearTextButton,
        leadingIconPath: widget.leadingIconPath,
        trailingIconPath: widget.trailingIconPath,
        leadingIconSize: widget.leadingIconSize,
        inputFormatters: [
          FilteringTextInputFormatter.deny(RegExp(r'^\s')),
          FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z\s]')),
          LengthLimitingTextInputFormatter(200),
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
