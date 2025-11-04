import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_step_1/organization_applicant_step_1_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class VerifyApplicant extends ConsumerWidget {
  const VerifyApplicant({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Format timer display
    String formatTimer(int seconds) {
      final minutes = seconds ~/ 60;
      final remainingSeconds = seconds % 60;
      return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
    }

    final state = ref.watch(organizationApplicantStepOneProvider);
    final viewmodel = ref.read(organizationApplicantStepOneProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B1Medium(
          text: 'Enter OTP',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        B3Medium(
          text: 'Enter the 4–digit OTP sent to your mobile number',
          color: AppColors.brandNeutral600,
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            B3Bold(text: state.mobileNumber),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: viewmodel.toggleIsMobileField,
              child: SvgPicture.asset(
                AppIcons.editPencilIcon,
                height: 16,
                width: 16,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        OtpInputField(
          otpLength: 4,
          initialOtp: state.otp,
          onOtpChanged: (value) {
            viewmodel.updateOtp(value);
          },
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            B4Regular(
              text: state.otpError.isNotEmpty ? state.otpError : formatTimer(state.timerSeconds),
              color: state.otpError.isNotEmpty ? AppColors.error : AppColors.brandNeutral500,
            ),
            GestureDetector(
              onTap: viewmodel.resendOtp,
              child: B4Medium(
                text: 'Resend OTP',
                color: AppColors.brandPrimary600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
