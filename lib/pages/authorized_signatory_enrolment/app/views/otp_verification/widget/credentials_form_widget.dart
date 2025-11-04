import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_widget.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/otp_verification/otp_verification_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CredentialsFormWidget extends ConsumerStatefulWidget {
  const CredentialsFormWidget({super.key});

  @override
  ConsumerState<CredentialsFormWidget> createState() =>
      _CredentialsFormWidgetState();
}

class _CredentialsFormWidgetState extends ConsumerState<CredentialsFormWidget> {
  late List<TextEditingController> pinControllers;
  late List<TextEditingController> confirmPinControllers;

  @override
  void initState() {
    super.initState();
    pinControllers = List.generate(4, (index) => TextEditingController());
    confirmPinControllers =
        List.generate(4, (index) => TextEditingController());

    // Add listeners to controllers
    for (int i = 0; i < 4; i++) {
      pinControllers[i].addListener(() => _updatePin());
      confirmPinControllers[i].addListener(() => _updateConfirmPin());
    }
  }

  @override
  void dispose() {
    for (var controller in pinControllers) {
      controller.dispose();
    }
    for (var controller in confirmPinControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  void _updatePin() {
    final pin = pinControllers.map((c) => c.text).join();
    ref.read(otpVerificationStateProvider.notifier).updatePin(pin);
  }

  void _updateConfirmPin() {
    final confirmPin = confirmPinControllers.map((c) => c.text).join();
    ref
        .read(otpVerificationStateProvider.notifier)
        .updateConfirmPin(confirmPin);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(otpVerificationStateProvider);
    final notifier = ref.read(otpVerificationStateProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B1Medium(text: 'Setup credentials', color: AppColors.brandNeutral900),
        const SizedBox(height: 20),

        // Username field
        _buildLabelWithIcon('Desired username*'),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: state.username,
          hasClearTextButton: true,
          hintText: 'Enter desired username',
          onTextChanged: (String value) {
            notifier.updateUsername(value);
          },
        ),
        if (state.usernameError != null) ...[
          const SizedBox(height: 4),
          Text(
            state.usernameError!,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
        ],

        const SizedBox(height: 20),
        const Divider(
            color: AppColors.brandNeutral300, thickness: 1, height: 1),
        const SizedBox(height: 20),

        // PIN field
        _buildLabelWithIcon('Desired PIN*'),
        const SizedBox(height: 8),
        OtpInputWidget(
          controllers: pinControllers,
          obscureText: !state.showPin,
          // Only show red border if there's a PIN mismatch
          hasError: state.hasPinMismatch,
        ),
        if (state.pinError != null) ...[
          const SizedBox(height: 4),
          Text(
            state.pinError!,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
        ],

        const SizedBox(height: 24),

        // Confirm PIN field
        _buildLabelWithIcon('Confirm PIN*'),
        const SizedBox(height: 8),
        OtpInputWidget(
          controllers: confirmPinControllers,
          obscureText: !state.showPin,
          // Only show red border if there's a PIN mismatch
          hasError: state.hasPinMismatch,
        ),
        if (state.confirmPinError != null) ...[
          const SizedBox(height: 4),
          Text(
            state.confirmPinError!,
            style: const TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
        ],

        const SizedBox(height: 8),

        // Show/Hide PIN toggle
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Expanded(child: SizedBox.shrink()),
            GestureDetector(
              onTap: () => notifier.togglePinVisibility(),
              child: Row(
                children: [
                  Text(
                    state.showPin ? 'Hide ' : 'Show ',
                    style: const TextStyle(
                        fontSize: 14, color: AppColors.brandPrimary600),
                  ),
                  SvgPicture.asset(
                    state.showPin
                        ? AppIcons.eyeClosedIcon
                        : AppIcons.eyeOpenedIconNew,
                    width: 20,
                    height: 20,
                    colorFilter: const ColorFilter.mode(
                        AppColors.brandPrimary600, BlendMode.srcIn),
                  ),
                ],
              ),
            ),
          ],
        ),

        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildLabelWithIcon(String text) {
    return Row(
      children: [
        B3Medium(text: text, color: AppColors.brandNeutral900),
        const SizedBox(width: 6),
        SvgPicture.asset(
          AppIcons.infoIcon,
          width: 16,
          height: 16,
          colorFilter: const ColorFilter.mode(
              AppColors.brandNeutral600, BlendMode.srcIn),
        ),
      ],
    );
  }
}
