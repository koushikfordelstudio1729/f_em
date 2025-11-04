import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ReasonField extends StatelessWidget {
  final String? hintText;
  final Function(String)? onChanged;
  final bool isOptional;
  final bool isMaximumLimit;
  // final bool isTitle;
  final String? title;
  final String? initialValue;

  const ReasonField({
    super.key,
    this.onChanged,
    this.isOptional = false,
    this.isMaximumLimit = false,
    this.hintText,
    // this.isTitle = false,
    this.title,
    this.initialValue,
  });
  bool _isValidInput(String value) {
    return value.trim().isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if ((title != null && title!.isNotEmpty) && hintText != null)
          Row(
            children: [
              B3Medium(text: title!, color: AppColors.brandNeutral900),
              if (isOptional) ...[
                const SizedBox(width: 4),
                B3Regular(
                  text: AppLocalizations.of(context)?.optional ?? '(optional)',
                  color: AppColors.brandNeutral600,
                )
              ],
            ],
          ),
        if ((title != null && title!.isNotEmpty) && hintText != null)
          const SizedBox(height: 8),

        // TextField container
        SizedBox(
          width: double.maxFinite,
          child: TextFormField(
            style: TextStyles.b3Medium(),
            maxLines: 4,
            initialValue: initialValue,
            maxLength: 200,
            decoration: InputDecoration(
              hintText: hintText,
              counterText: '',
              hintStyle: TextStyles.b3Medium(color: AppColors.brandNeutral400),
              contentPadding:
                  const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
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
                  color: AppColors.brandNeutral400,
                  width: 1.0,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(
                  color: AppColors.brandPrimary600,
                  width: 1.0,
                ),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
                borderSide: const BorderSide(
                  color: AppColors.stateRed400,
                  width: 1.0,
                ),
              ),
            ),
            // onChanged: onChanged,
            onChanged: (value) {
              if (_isValidInput(value)) {
                if (onChanged != null) {
                  onChanged!(value);
                }
              } else {
                if (onChanged != null) {
                  onChanged!(''); // Pass empty string if input is invalid
                }
              }
            },
            onTapOutside: (_) {
              FocusScope.of(context).unfocus();
            },
          ),
        ),
        if (isMaximumLimit) ...[
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              B4Medium(
                text: AppLocalizations.of(context)
                        ?.maximum_200_characters_allowed ??
                    'Maximum 200 characters allowed',
                color: AppColors.brandNeutral600,
              ),
            ],
          ),
        ],
        const SizedBox(height: 4),
      ],
    );
  }
}
