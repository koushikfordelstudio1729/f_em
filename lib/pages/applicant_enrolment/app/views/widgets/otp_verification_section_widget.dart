import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OtpVerificationSectionWidget extends StatelessWidget {
  final String email;
  final String otpValue;
  final bool isOtpExpired;
  final int secondsRemaining;
  final Function(String) onOtpChanged;
  final VoidCallback onResendOtp;
  final VoidCallback onGoBackToEmail;

  const OtpVerificationSectionWidget({
    super.key,
    required this.email,
    required this.otpValue,
    required this.isOtpExpired,
    required this.secondsRemaining,
    required this.onOtpChanged,
    required this.onResendOtp,
    required this.onGoBackToEmail,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Email display with edit option
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            B3Medium(
              text: email,
              color: AppColors.brandNeutral900,
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: onGoBackToEmail,
              behavior: HitTestBehavior.translucent,
              child: SvgPicture.asset(
                AppIcons.editIcon,
                height: 20,
                width: 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral900,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),

        // OTP Input Fields
        Row(
          children: List.generate(4, (index) {
            return Expanded(
              child: Container(
                margin: EdgeInsets.only(right: index < 3 ? 12 : 0),
                child: TextField(
                  onChanged: (value) {
                    if (value.length == 1 && index < 3) {
                      FocusScope.of(context).nextFocus();
                    } else if (value.isEmpty && index > 0) {
                      FocusScope.of(context).previousFocus();
                    }

                    final currentOtp = otpValue.split('');
                    while (currentOtp.length <= index) {
                      currentOtp.add('');
                    }
                    currentOtp[index] = value;
                    onOtpChanged(currentOtp.join());
                  },
                  maxLength: 1,
                  keyboardType: TextInputType.number,
                  textAlign: TextAlign.center,
                  decoration: InputDecoration(
                    counterText: '',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide:
                          const BorderSide(color: AppColors.brandNeutral300),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide:
                          const BorderSide(color: AppColors.brandNeutral300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide:
                          const BorderSide(color: AppColors.brandPrimary600),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 16),

        // Timer / Resend
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            B4Regular(
              text: '00:${secondsRemaining.toString().padLeft(2, '0')}',
              color: AppColors.brandNeutral600,
            ),
            GestureDetector(
              onTap: isOtpExpired ? onResendOtp : null,
              behavior: HitTestBehavior.translucent,
              child: B4Medium(
                text: 'Resend OTP',
                color: isOtpExpired
                    ? AppColors.brandPrimary600
                    : AppColors.brandNeutral300, // Greyed out if not expired
              ),
            ),
          ],
        ),
      ],
    );
  }
}
