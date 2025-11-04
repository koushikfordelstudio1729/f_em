import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/email_verification/email_verification_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/email_verification/widget/otp_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';

class EmailVerificationView extends ConsumerWidget {
  const EmailVerificationView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(emailVerificationStateProvider);
    final viewModel = ref.read(emailVerificationStateProvider.notifier);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              B1Medium(
                text: state.buttonText == "Get OTP"
                    ? 'Email ID verification'
                    : 'Enter OTP',
                color: AppColors.brandNeutral900,
              ),
              const SizedBox(height: 8),
              B3Medium(
                text: state.buttonText == "Get OTP"
                    ? '4–digit code will be sent to your registered\nemail ID'
                    : 'Enter the 4–digit OTP sent to your email ID.',
                color: AppColors.brandNeutral600,
              ),
              const SizedBox(height: 24),
              state.buttonText == 'Get OTP'
                  ? EmailTextFieldWidget(
                      initialText: state.email,
                      hasClearTextButton: true,
                      onTextChanged: (text) {
                        viewModel.setEmail(text);
                      },
                    )
                  : OtpSection(
                      email: state.email,
                      controllers: state.otpControllers,
                      obscureText: false,
                      hasError: state.errorText.isNotEmpty,
                      errorMessage: state.errorText,
                      onChanged: () {
                        viewModel.updateOtpControllers(state.otpControllers);
                      },
                      isOtpExpired: state.isOtpExpired,
                      secondsRemaining: state.secondsRemaining,
                      resendOtp: () {},
                      goBackToEmailInput: () {
                        viewModel.goBackToEmailInput();
                      },
                    ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
