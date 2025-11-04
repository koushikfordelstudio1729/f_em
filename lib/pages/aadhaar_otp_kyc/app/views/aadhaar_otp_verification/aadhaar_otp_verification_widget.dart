import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/providers/aadhaar_otp_kyc_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/views/aadhaar_otp_verification/aadhaar_otp_verification_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class AadhaarOtpVerificationPage extends ConsumerWidget {
  const AadhaarOtpVerificationPage({super.key});

  String formatTimer(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(aadhaarOtpVerificationProvider);
    final viewModel = ref.read(aadhaarOtpVerificationProvider.notifier);
    final parentViewModel = ref.read(aadhaarOtpKycProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => parentViewModel.goToPreviousStep(),
                child: SvgPicture.asset(
                  AppIcons.leftArrowIcon,
                  width: 24.0,
                  height: 24.0,
                  colorFilter: const ColorFilter.mode(
                    AppColors.brandNeutral900,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              H1Medium(text: "Enter OTP"),
              const SizedBox(height: 4),
              B3Medium(text: "Enter the OTP sent to your mobile number"),
              const SizedBox(height: 24),
              B3Medium(text: "73183463420"),
              const SizedBox(height: 32),
              OtpInputField(
                initialOtp: state.otp,
                onOtpChanged: (otp) => viewModel.updateDigit(otp),
                otpLength: 6,
                isError: state.otpError.isNotEmpty,
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  B3Regular(
                    text: state.otpError.isNotEmpty ? state.otpError : formatTimer(state.timerSeconds),
                    color: state.otpError.isNotEmpty ? AppColors.error : AppColors.brandPrimary600,
                  ),
                  GestureDetector(
                    onTap: state.isTimerRunning ? null : viewModel.resendOtp,
                    child: B3Medium(
                      text: "Resend OTP",
                      color: state.isTimerRunning
                          ? AppColors.brandNeutral400
                          : AppColors.brandPrimary600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
                CustomCheckbox(
                isChecked: state.isChecked,
                onTap: viewModel.toggleCheckbox,
                showFullText: state.showFullText,
                showReadMore: true,
                text: state.showFullText
                  ? "I am the holder of the above Aadhar number. I hereby agree to authenticate my Aadhaar details with UIDAI and consent to share my Aadhaar information for KYC purposes."
                  : "I am the holder of the above Aadhar number. I hereby agree to authenticate...",

                onToggleReadMore: viewModel.toggleReadMore,
                ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: SolidButtonWidget(
                  label: "Authenticate user",
                  onPressed: viewModel.authenticate,
                  isEnabled: state.canAuthenticate,
                  isLoading: state.isAuthenticating,
                ),
              ),
              const SizedBox(height: 4),
              const FooterWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
