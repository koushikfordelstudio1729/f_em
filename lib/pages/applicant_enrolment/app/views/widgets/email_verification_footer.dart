import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/email_verification/widget/terms_policy_widget.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';

class EmailVerificationFooter extends StatelessWidget {
  final bool showOtp;
  final bool isEmailValid;
  final bool isOtpFilled;
  final bool isVerifying;
  final VoidCallback onGetOtp;
  final VoidCallback onSubmit;

  const EmailVerificationFooter({
    super.key,
    required this.showOtp,
    required this.isEmailValid,
    required this.isOtpFilled,
    required this.isVerifying,
    required this.onGetOtp,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final bool isButtonEnabled = showOtp ? isOtpFilled : isEmailValid;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Column(
        children: [
          const TermsPolicyWidget(),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: showOtp ? 'Submit' : 'Get OTP',
              labelColor: AppColors.brandPrimary50,
              backgroundColor: AppColors.brandPrimary600,
              onPressed:
                  isButtonEnabled ? (showOtp ? onSubmit : onGetOtp) : null,
              isLoading: showOtp && isVerifying,
              isEnabled: isButtonEnabled,
            ),
          ),
          const SizedBox(height: 16),
          const FooterWidget(),
        ],
      ),
    );
  }
}
