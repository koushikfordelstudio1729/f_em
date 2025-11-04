import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/mobile_verification/mobile_verification_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class MobileVerificationPage extends ConsumerStatefulWidget {
  const MobileVerificationPage({super.key});

  @override
  ConsumerState<MobileVerificationPage> createState() =>
      _MobileVerificationPageState();
}

class _MobileVerificationPageState
    extends ConsumerState<MobileVerificationPage> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(mobileVerificationProvider);

    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: state.isMobileField
              ? _buildMobileField(ref)
              : _buildOtpField(ref),
        ),
      ),
    );
  }

  Widget _buildMobileField(WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B1Medium(text: "Mobile number verification"),
        const SizedBox(height: 4),
        B3Medium(
            text: '4-digit code will be sent to your registered mobile number'),
        const SizedBox(height: 20),
        B3Medium(text: 'Mobile*'),
        const SizedBox(height: 10),
        MobileTextFieldWidget(
          initialText: ref.watch(mobileVerificationProvider).mobileNumber,
          hintText: 'Enter mobile number',
          onTextChanged: (text) {
            ref
                .read(mobileVerificationProvider.notifier)
                .updateMobileNumber(text);
          },
        ),
      ],
    );
  }

  Widget _buildOtpField(WidgetRef ref) {
    final state = ref.watch(mobileVerificationProvider);
    final viewModel = ref.read(mobileVerificationProvider.notifier);

    // Format timer display
    String formatTimer(int seconds) {
      final minutes = seconds ~/ 60;
      final remainingSeconds = seconds % 60;
      return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B1Medium(text: "Enter OTP"),
        const SizedBox(height: 4),
        B3Medium(text: 'Enter the 4-digit OTP sent to your mobile number'),
        const SizedBox(height: 24),
        Row(
          children: [
            B3Medium(text: state.mobileNumber),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                viewModel.toggleIsMobileField();
              },
              child: SvgPicture.asset(
                AppIcons.editIcon,
                width: 24.0,
                height: 24.0,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral900,
                  BlendMode.srcIn,
                ),
              ),
            )
          ],
        ),
        const SizedBox(height: 32),
        OtpInputField(
          otpLength: 4,
          initialOtp: state.otp,
          onOtpChanged: (value) {
            viewModel.updateOtp(value);
          },
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            B3Regular(
              text: formatTimer(state.timerSeconds),
              color: AppColors.brandNeutral600,
            ),
            GestureDetector(
              onTap: state.isTimerRunning
                  ? null
                  : () {
                      viewModel.resendOtp();
                    },
              child: B3Medium(
                text: "Resend OTP",
                color: state.isTimerRunning
                    ? AppColors.brandNeutral400 // Disabled color
                    : AppColors.brandPrimary600, // Enabled color
              ),
            )
          ],
        ),
      ],
    );
  }
}
