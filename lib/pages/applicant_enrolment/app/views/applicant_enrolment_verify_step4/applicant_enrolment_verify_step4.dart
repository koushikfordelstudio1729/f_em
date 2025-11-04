import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/email_input_section_widget.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/email_verification_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_verify_step4/applicant_enrolment_step4_di.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/otp_verification_section_widget.dart';

class ApplicantEnrolmentVerifyStep4 extends ConsumerWidget {
  const ApplicantEnrolmentVerifyStep4({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(applicantEnrolmentStep4Provider);
    final viewModel = ref.read(applicantEnrolmentStep4Provider.notifier);

    return SafeArea(
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  Text(
                    state.showOtp ? 'Enter OTP' : 'Email ID verification',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.showOtp
                        ? 'Enter the 4-digit OTP sent to your email ID'
                        : '4-digit code will be sent to your registered\nemail ID',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 24),
                  if (!state.showOtp)
                    EmailInputSectionWidget(
                      email: state.email,
                      onEmailChanged: viewModel.setEmail,
                    )
                  else
                    OtpVerificationSectionWidget(
                      email: state.email,
                      otpValue: state.otp,
                      isOtpExpired: state.isOtpExpired,
                      secondsRemaining: state.secondsRemaining,
                      onOtpChanged: viewModel.setOtp,
                      onResendOtp: viewModel.resendOtp,
                      onGoBackToEmail: viewModel.goBackToEmailInput,
                    ),
                ],
              ),
            ),
          ),
          EmailVerificationFooter(
            showOtp: state.showOtp,
            isEmailValid: viewModel.isEmailValid(state.email),
            isOtpFilled: state.otp.length == 4,
            isVerifying: state.isVerifying,
            onGetOtp: viewModel.showOtpSection,
            onSubmit: () {
                viewModel.verifyOtp();
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
