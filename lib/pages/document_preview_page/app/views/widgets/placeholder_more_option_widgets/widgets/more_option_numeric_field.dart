import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';

class MoreOptionNumericField extends StatelessWidget {
  final String label;
  final String hintText;
  final String initialValue;
  final ValueChanged<String> onChanged;
  final bool isInfo;
  final VoidCallback? onInfoClicked;
  final bool allowDecimals;
  final int? maxLength;

  const MoreOptionNumericField({
    Key? key,
    required this.label,
    required this.hintText,
    required this.initialValue,
    required this.onChanged,
    this.isInfo = false,
    this.onInfoClicked,
    this.allowDecimals = false,
    this.maxLength,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            B3Medium(text: label),
            if (isInfo && onInfoClicked != null) ...[
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onInfoClicked,
                child: SvgPicture.asset(
                  AppIcons.infoIcon,
                  width: 18,
                  height: 18,
                  colorFilter: const ColorFilter.mode(
                    AppColors.brandNeutral600,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 8),
        TextFormField(
          initialValue: initialValue,
          onChanged: onChanged,
          style: TextStyles.b3Medium(),
          keyboardType: TextInputType.number,
          inputFormatters: [
            if (maxLength != null) LengthLimitingTextInputFormatter(maxLength),
            // Only allow numbers and optionally decimal point
            FilteringTextInputFormatter.allow(
              allowDecimals ? RegExp(r'[0-9.]') : RegExp(r'[0-9]'),
            ),
          ],
          decoration: InputDecoration(
            isCollapsed: true,
            contentPadding: const EdgeInsetsDirectional.symmetric(
              vertical: 12.0,
              horizontal: 16.0,
            ),
            hintText: hintText,
            hintStyle: TextStyles.b3Medium(
              color: AppColors.brandNeutral400,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandNeutral200,
                width: 1.0,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandNeutral200,
                width: 1.0,
              ),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(8.0)),
              borderSide: BorderSide(
                color: AppColors.brandPrimary600,
                width: 1.0,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
