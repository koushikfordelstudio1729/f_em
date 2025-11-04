import 'package:em_signer_flutter/commons/components/otp_input_field/otp_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';

class OtpSection extends StatelessWidget {
  final String email;
  final List<TextEditingController> controllers;
  final bool obscureText;
  final bool hasError;
  final String? errorMessage;
  final VoidCallback? onChanged;
  final bool isOtpExpired;
  final int secondsRemaining;
  final VoidCallback resendOtp;
  final VoidCallback goBackToEmailInput;

  const OtpSection({
    super.key,
    required this.email,
    required this.controllers,
    this.obscureText = false,
    this.hasError = false,
    this.errorMessage,
    this.onChanged,
    required this.isOtpExpired,
    required this.secondsRemaining,
    required this.resendOtp,
    required this.goBackToEmailInput,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            B3Medium(
              text: email,
              color: AppColors.brandNeutral900,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8.0),
              child: GestureDetector(
                onTap: goBackToEmailInput,
                child: SvgPicture.asset(
                  AppIcons.editIcon,
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(
                    AppColors.brandNeutral900,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        OtpInputWidget(
          controllers: controllers,
          obscureText: obscureText,
          hasError: hasError,
          errorMessage: errorMessage,
          onChanged:
              onChanged, // Pass onChanged callback to update the viewmodel
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (errorMessage != null && errorMessage!.isNotEmpty)
              B3Regular(
                text: errorMessage!,
                color: Colors.red,
              )
            else if (!isOtpExpired && secondsRemaining > 0)
              B3Regular(
                text: '00:${secondsRemaining.toString().padLeft(2, '0')}',
                color: AppColors.brandNeutral600,
              )
            else
              const SizedBox.shrink(),
            TextButton(
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
              ),
              onPressed: isOtpExpired ? resendOtp : null,
              child: B3Medium(
                text: 'Resend OTP',
                color: AppColors.brandPrimary600,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
