import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class TermsAndConditionsText extends StatelessWidget {
  const TermsAndConditionsText({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        alignment: WrapAlignment.center,
        children: [
          B3Regular(text: "By proceeding, you agree with our "),
          GestureDetector(
            onTap: () => {},
            child: B3Medium(
              text: "Terms & Conditions",
              color: AppColors.brandPrimary600,
            ),
          ),
          B3Medium(text: " and "),
          GestureDetector(
            onTap: () => {},
            child: B3Medium(
              text: "Privacy Policy",
              color: AppColors.brandPrimary600,
            ),
          ),
        ],
      ),
    );
  }
}
