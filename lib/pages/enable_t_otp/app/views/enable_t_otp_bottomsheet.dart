import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/enable_t_otp/app/providers/enable_t_otp_provider.dart';
import 'package:em_signer_flutter/pages/enable_t_otp/app/views/widgets/enable_t_otp_bottomsheet_success.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class EnableTOtpBottomsheet extends ConsumerWidget {
  const EnableTOtpBottomsheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(enableTOtpProvider);
    final viewModel = ref.read(enableTOtpProvider.notifier);

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(
        children: [
          // Header
          Row(
            children: [
              GestureDetector(
                onTap: () => Navigator.of(context).pop(),
                child: SvgPicture.asset(
                  AppIcons.leftArrowIcon,
                  width: 24,
                  height: 24,
                  colorFilter:
                      const ColorFilter.mode(Colors.black, BlendMode.srcIn),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(child: H2Medium(text: "Enable T-OTP")),
            ],
          ),
          const SizedBox(height: 24),

          // Scrollable content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  B3Medium(text: 'Follow the below steps:'),
                  const SizedBox(height: 16),
                  _buildWarning(),
                  const SizedBox(height: 24),
                  _buildStep("1.",
                      "Install the T-OTP Authenticator App (preferably Google Authenticator) on your mobile."),
                  const SizedBox(height: 16),
                  _buildStep("2.",
                      "Enter the unique code below in the Authenticator App."),
                  const SizedBox(height: 16),
                  _buildStep("3.", "App will generate and display a T-OTP."),
                  const SizedBox(height: 16),
                  _buildStep("4.", "Enter the T-OTP below and click proceed."),
                  const SizedBox(height: 32),
                  _buildUniqueCodeBox(state.uniqueCode),
                  const SizedBox(height: 28),
                  B3Medium(text: 'Enter T-OTP'),
                  const SizedBox(height: 12),
                  NumericTextfieldWidget(
                    initialText: "",
                    hintText: 'Enter T-OTP',
                    onTextChanged: viewModel.updateTotpCode,
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),

          // Bottom section with button and footer
          SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  child: SolidButtonWidget(
                    label: 'Proceed',
                    onPressed: () {
                      openCustomBottomSheet(
                        context: context,
                        child: EnableTOtpBottomsheetSuccess(
                          title: "T-OTP enabled successfully!",
                          buttonLabel: "Got it",
                          onButtonPressed: () {
                            context.pop();
                            context.pop();
                          },
                        ),
                      );
                    },
                    isEnabled: viewModel.isFormValid(),
                  ),
                ),
                const SizedBox(height: 16),
                const FooterWidget(),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStep(String step, String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          step,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ),
      ],
    );
  }

  Widget _buildWarning() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF6F1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFFDAB7A), width: 1),
      ),
      child: B4Medium(
        text:
            'Ensure your mobile time is accurate and set to automatic timezone.',
        color: AppColors.brandNeutral900,
      ),
    );
  }

  Widget _buildUniqueCodeBox(String code) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 24),
      decoration: BoxDecoration(
        color: AppColors.accentIndigo50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          B3Medium(text: "Unique Code"),
          const SizedBox(height: 10),
          Text(
            code,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              letterSpacing: 6,
            ),
          ),
        ],
      ),
    );
  }
}
