import 'dart:ui';

import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';

class DscApplicantVerificationBottomSheet extends StatelessWidget {
  final VoidCallback onPressed;

  const DscApplicantVerificationBottomSheet({
    super.key,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 16),
          Image.asset(
            AppImages.iconParkSuccess,
            width: 97,
            height: 97,
          ),
          const SizedBox(height: 24),
          H2Medium(
            text:
                'The respective DSC Applicant is successfully verified by Authorised Signatory.',
            color: AppColors.brandNeutral900,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          B3Medium(
            text:
                'We have notified the DSC Applicant through email to complete their KYC. Once the KYC is completed, CA will check and verify the applicant.',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: SolidButtonWidget(
              label: 'Okay',
              onPressed: () {
              Navigator.of(context).pop();
              onPressed();
              },
            ),
          ),
          const SizedBox(height: 16),
          const FooterWidget(),
        ],
      ),
    );
  }
}
