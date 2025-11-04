import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/term_condition_text/app/views/term_condition_text.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/providers/device_authentication_provider.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/views/otp_verification_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class DeviceAuthenticationPage extends ConsumerWidget {
  const DeviceAuthenticationPage({super.key});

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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      H1Medium(text: 'Device authentication'),
                      const SizedBox(height: 4),
                      B3Medium(
                          text:
                              'Use device credentials to access the Application'),
                      const SizedBox(height: 24),
                      B3Medium(text: 'Account username*'),
                      const SizedBox(height: 8),
                      AlphaNumericTextfieldWidget(
                        onTextChanged: viewModel.updateUsername,
                        hintText: "Enter username here",
                        initialText: state.username,
                      ),
                      const SizedBox(height: 24),
                      B3Medium(text: 'Account PIN*'),
                      const SizedBox(height: 8),
                      NumericTextfieldWidget(
                        onTextChanged: viewModel.updatePin,
                        hintText: "Enter PIN here",
                        initialText: state.pin,
                      ),
                      const SizedBox(height: 24),
                      B3Medium(text: 'Mobile*'),
                      const SizedBox(height: 8),
                      MobileTextFieldWidget(
                        onTextChanged: viewModel.updateMobile,
                        hintText: "Enter mobile number here",
                        initialText: state.mobile,
                      ),
                      if (state.errorMessage != null) ...[
                        const SizedBox(height: 16),
                        Text(
                          state.errorMessage!,
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const TermsAndConditionsText(),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: SolidButtonWidget(
                      label: 'Get OTP',
                      onPressed: state.canProceedFromDeviceAuth
                          ? () async {
                              await viewModel.requestOtp();
                              if (context.mounted &&
                                  state.canProceedFromDeviceAuth) {
                                    context.pushNamed('DeviceAuthenticationOtpVerificationPage');
                              }
                            }
                          : null,
                      isEnabled: state.canProceedFromDeviceAuth,
                      isLoading: state.isLoading,
                      backgroundColor: state.canProceedFromDeviceAuth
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
