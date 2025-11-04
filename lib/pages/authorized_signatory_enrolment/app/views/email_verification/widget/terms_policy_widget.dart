import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class TermsPolicyWidget extends StatelessWidget {
  const TermsPolicyWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        children: [
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: B3Regular(
              text: 'By proceeding, you agree with our ',
              color: AppColors.brandNeutral600,
            ),
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: B3Medium(
              text: 'Terms & Conditions',
              color: AppColors.brandPrimary600,
            ),
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: B3Regular(
              text: ' and ',
              color: AppColors.brandNeutral600,
            ),
          ),
          WidgetSpan(
            alignment: PlaceholderAlignment.middle,
            child: B3Medium(
              text: 'Privacy Policy',
              color: AppColors.brandPrimary600,
            ),
          ),
        ],
      ),
    );
  }
}
