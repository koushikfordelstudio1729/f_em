import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/mobile_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/base_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MobileTextFieldWidget extends BaseTextfieldWidget {
  final String initialText;
  final bool hasClearTextButton;
  final String? leadingIconPath;
  final double? leadingIconSize;
  final String? trailingIconPath;
  final String countryCode;

  const MobileTextFieldWidget({
    super.key,
    this.initialText = '',
    this.hasClearTextButton = false,
    this.leadingIconPath,
    this.leadingIconSize,
    this.trailingIconPath,
    this.countryCode = '+91',
    String? hintText,
    super.enabled,
    super.readOnly,
    super.focusNode,
    required super.onTextChanged,
    super.onBlurred,
    super.onFocused,
    super.onSubmitted,
  }) : super(
          hintText: hintText ?? 'Enter mobile number',
        );

  @override
  MobileTextFieldWidgetState createState() => MobileTextFieldWidgetState();
}

class MobileTextFieldWidgetState
    extends BaseTextfieldWidgetState<MobileTextFieldWidget> {
  @override
  BaseTextFieldViewModel createViewModel() {
    return MobileTextFieldViewModel(
      TextFieldEntity(
        text: widget.initialText,
        hasClearTextButton: widget.hasClearTextButton,
        leadingIconPath: widget.leadingIconPath,
        trailingIconPath: widget.trailingIconPath,
        leadingIconSize: widget.leadingIconSize,
        inputFormatters: [
          FilteringTextInputFormatter.digitsOnly,
          LengthLimitingTextInputFormatter(10),
        ],
        keyboardType: TextInputType.phone,
        isAllowedSpaces: false,
      ),
    );
  }

  @override
  Widget? buildLeadingIcon(TextFieldEntity state) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 16.0, end: 8.0),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (state.leadingIconPath != null) ...[
            SvgPicture.asset(
              state.leadingIconPath!,
              width: state.leadingIconSize ?? 16,
              height: state.leadingIconSize ?? 16,
            ),
            const SizedBox(width: 8.0),
          ],
          B3Medium(text: widget.countryCode),
          const SizedBox(width: 8.0),
        ],
      ),
    );
  }

  @override
  Widget? buildTrailingIcon(TextFieldEntity state) {
    if (state.hasClearTextButton && state.text.isNotEmpty) {
      return IconButton(
        icon: SvgPicture.asset(
          AppIcons.fileUploadIcon,
          width: 16,
          height: 16,
        ),
        onPressed: viewModel.clearText,
      );
    } else if (state.trailingIconPath != null) {
      return Padding(
        padding: const EdgeInsetsDirectional.only(start: 8.0, end: 16.0),
        child: SvgPicture.asset(
          state.trailingIconPath!,
          width: 16,
          height: 16,
        ),
      );
    }
    return null;
  }
}
