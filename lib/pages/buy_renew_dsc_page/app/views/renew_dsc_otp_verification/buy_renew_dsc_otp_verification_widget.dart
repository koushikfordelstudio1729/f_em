import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_field.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/providers/buy_renew_dsc_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class BuyRenewDscOtpVerificationWidget extends ConsumerStatefulWidget {
  const BuyRenewDscOtpVerificationWidget({
    super.key,
  });
  @override
  ConsumerState<BuyRenewDscOtpVerificationWidget> createState() =>
      _BuyRenewDscOtpVerificationWidgetState();
}

class _BuyRenewDscOtpVerificationWidgetState
    extends ConsumerState<BuyRenewDscOtpVerificationWidget> {
  final _controllers = List.generate(4, (_) => TextEditingController());
  final _focusNodes = List.generate(4, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNodes.first.requestFocus();
    });
  }

  @override
  void dispose() {
    for (var c in _controllers) {
      c.dispose();
    }
    for (var f in _focusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  void _onOtpChanged() {
    final otp = _controllers.map((c) => c.text).join();
    ref.read(buyRenewDscProvider.notifier).updateOtp(otp);
  }

  void _onResend() {
    // Clear controllers
    for (var c in _controllers) {
      c.clear();
    }
    _focusNodes.first.requestFocus();

    // Call view model resend
    ref.read(buyRenewDscProvider.notifier).resendOtp();
  }

  @override
  Widget build(BuildContext context) {
    final parentViewModel = ref.read(buyRenewDscProvider.notifier);
    final parentState = ref.watch(buyRenewDscProvider);

    // Format timer display
    String formatTimer(int seconds) {
      final minutes = seconds ~/ 60;
      final remainingSeconds = seconds % 60;
      return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
    }

    // Update controllers when OTP changes from state
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final otp = (parentState.otp ?? '').padRight(4, ' ');
      final otpDigits = otp.split('');

      for (int i = 0; i < _controllers.length; i++) {
        final digit = otpDigits.length > i ? otpDigits[i] : '';
        if (_controllers[i].text != digit) {
          _controllers[i].text = digit;
        }
      }
    });

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: SvgPicture.asset(AppIcons.leftArrowIcon),
                  onPressed: parentViewModel.handleBack,
                ),
              ),
            ),

            // Main content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    H1Medium(
                      text: 'Enter OTP',
                      color: AppColors.brandNeutral900,
                    ),
                    const SizedBox(height: 8),
                    B3Medium(
                      text: 'Enter the 4-digit OTP sent to your mobile number',
                      color: AppColors.brandNeutral600,
                    ),
                    const SizedBox(height: 24),

                    Row(
                      children: [
                        B3Medium(
                          text: parentState.mobile,
                          color: AppColors.brandNeutral900,
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: parentViewModel.handleMobileNumberEdit,
                          child: SvgPicture.asset(
                            AppIcons.editIcon,
                            width: 18,
                            height: 18,
                            colorFilter: const ColorFilter.mode(
                              AppColors.brandNeutral900,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // OTP Section
                    const SizedBox(height: 32),
                    OtpInputField(
                      otpLength: 4,
                      initialOtp: parentState.otp,
                      onOtpChanged: (value) {
                        ref.read(buyRenewDscProvider.notifier).updateOtp(value);
                      },
                      isError: !parentState.isOtpValid,
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (parentState.otp.length == 4 && !parentState.isOtpValid)
                          B3Regular(
                            text: 'Please enter the correct OTP',
                            color: AppColors.error,
                          )
                        else
                          B3Regular(
                            text: formatTimer(parentState.secondsRemaining),
                            color: AppColors.brandNeutral600,
                          ),
                        GestureDetector(
                          onTap: parentState.isOtpExpired
                              ? () {
                                  parentViewModel.resendOtp();
                                }
                              : null,
                          child: B3Medium(
                            text: "Resend OTP",
                            color: parentState.isOtpExpired
                                ? AppColors.brandPrimary600 // Enabled
                                : AppColors.brandNeutral400, // Disabled
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (parentState.otpError.isNotEmpty)
                      B3Regular(
                        text: parentState.otpError,
                        color: Colors.red,
                      ),
                  ],
                ),
              ),
            ),

            // Action Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: SolidButtonWidget(
                      labelColor: AppColors.brandPrimary50,
                      isEnabled: parentState.otp.length == 4,
                      label: 'Authenticate & proceed',
                      onPressed: () => parentViewModel.validateAndProceed(),
                      isLoading: parentState.isLoading,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const FooterWidget(),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
