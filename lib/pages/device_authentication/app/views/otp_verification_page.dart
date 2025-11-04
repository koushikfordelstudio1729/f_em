import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/providers/device_authentication_provider.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/viewmodels/device_authentication_state.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/viewmodels/device_authentication_viewmodel.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/views/download_device_certificate_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class OtpVerificationPage extends ConsumerWidget {
  const OtpVerificationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(deviceAuthenticationProvider);
    final viewModel = ref.read(deviceAuthenticationProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Column(
            children: [
              Image.asset(AppImages.mobilePki),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: SvgPicture.asset(
                    AppIcons.leftArrowIcon,
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: _buildOtpField(context, ref, state, viewModel),
                ),
              ),
              Column(
                children: [
                  B3Regular(
                    text: "On clicking the Proceed button, an email will be",
                  ),
                  B3Regular(
                    text: "sent to your registered email id with a new ",
                  ),
                  B3Regular(
                    text: "application number & password",
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButtonWidget(
                      label: 'Decline',
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SolidButtonWidget(
                      label: 'Proceed',
                      onPressed: state.canProceedFromOtp
                          ? () async {
                              await viewModel.verifyOtp();
                              if (context.mounted && !state.isLoading) {
                                context.pushNamed('DownloadDeviceCertificatePage');
                              }
                            }
                          : null,
                      isEnabled: state.canProceedFromOtp,
                      isLoading: state.isLoading,
                      backgroundColor: state.canProceedFromOtp
                          ? AppColors.brandPrimary600
                          : AppColors.brandNeutral300,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const FooterWidget(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOtpField(
    BuildContext context,
    WidgetRef ref,
    DeviceAuthenticationState state,
    DeviceAuthenticationViewmodel viewModel,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B1Medium(text: "Enter OTP"),
        const SizedBox(height: 4),
        B3Medium(text: 'Enter the 4-digit OTP sent to your mobile number'),
        const SizedBox(height: 24),
        Row(
          children: [
            B3Medium(
                text: state.mobile.isNotEmpty ? state.mobile : "84119 87231"),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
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
          onOtpChanged: viewModel.updateOtp,
        ),
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            B3Regular(
              text: viewModel.formatTimer(state.otpTimer),
              color: AppColors.brandNeutral600,
            ),
            GestureDetector(
              onTap: state.canResendOtp ? viewModel.resendOtp : null,
              child: B3Medium(
                text: "Resend OTP",
                color: state.canResendOtp
                    ? AppColors.brandPrimary600
                    : AppColors.brandNeutral400,
              ),
            )
          ],
        ),
        if (state.errorMessage != null) ...[
          const SizedBox(height: 16),
          Text(
            state.errorMessage!,
            style: const TextStyle(color: Colors.red),
          ),
        ],
      ],
    );
  }
}
