import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/commons/components/switch/app/views/custom_switch.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/custom_authentication/app/providers/custom_authentication_pin_create_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomAuthenticationPinCreatePage extends ConsumerWidget {
  const CustomAuthenticationPinCreatePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(customAuthenticationPinCreateProvider);
    final viewModel = ref.read(customAuthenticationPinCreateProvider.notifier);
    final bool showPinError = state.setupPin.isNotEmpty &&
        state.confirmPin.isNotEmpty &&
        state.setupPin != state.confirmPin;
    final bool isValid = viewModel.isSetupCredentialsValid();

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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      H1Medium(text: 'Custom authentication'),
                      const SizedBox(height: 4),
                      B3Medium(
                          text: 'Create custom PIN to access the Application'),
                      const SizedBox(height: 24),

                      B3Medium(text: 'Enter App PIN*'),
                      const SizedBox(height: 4),
                      OtpInputField(
                        initialOtp: state.setupPin,
                        obscureText: state.obscurePin,
                        onOtpChanged: viewModel.updateSetupPin,
                      ),
                      const SizedBox(height: 24),
                      B3Medium(text: 'Confirm App PIN*'),
                      const SizedBox(height: 4),
                      OtpInputField(
                        initialOtp: state.confirmPin,
                        obscureText: state.obscurePin,
                        isError: showPinError,
                        onOtpChanged: viewModel.updateConfirmPin,
                      ),
                      const SizedBox(height: 8),
                      if (showPinError)
                        B3Medium(
                          text: 'PIN does not match',
                          color: AppColors.stateRed600,
                        ),
                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: viewModel.toggleObscure,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              B3Bold(
                                text: state.obscurePin ? 'Show' : 'Hide',
                                color: AppColors.brandPrimary600,
                              ),
                              const SizedBox(width: 4),
                              SvgPicture.asset(
                                state.obscurePin
                                    ? AppIcons.eyeOpenedIconNew
                                    : AppIcons.eyeClosedIconNew,
                                width: 20,
                                height: 20,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.brandPrimary600,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),
                      const Divider(
                          thickness: 0.4, color: AppColors.brandNeutral600),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          B3Medium(text: 'Enable fingerprint authentication'),
                          CustomSwitch(
                            value: state.fingerprintEnabled,
                            onChanged: viewModel.toggleFingerprint,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButtonWidget(
                      label: 'Back',
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: SolidButtonWidget(
                      label: 'Submit',
                      onPressed: isValid ? () => viewModel.submit(context) : null,
                      isEnabled: isValid,
                      isLoading: false,
                      backgroundColor: isValid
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
}
