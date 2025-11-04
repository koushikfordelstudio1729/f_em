import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CredentialsFormWidget extends StatelessWidget {
  final String username;
  final String pin;
  final String confirmPin;
  final bool obscurePin;
  final bool obscureConfirmPin;
  final String? pinErrorMessage;
  final Function(String) onUsernameChanged;
  final Function(int, String) onPinDigitChanged;
  final Function(int, String) onConfirmPinDigitChanged;
  final VoidCallback onTogglePinVisibility;
  final VoidCallback onToggleConfirmPinVisibility;
  final String Function(int) getPinDigitAt;
  final String Function(int) getConfirmPinDigitAt;

  const CredentialsFormWidget({
    super.key,
    required this.username,
    required this.pin,
    required this.confirmPin,
    required this.obscurePin,
    required this.obscureConfirmPin,
    this.pinErrorMessage,
    required this.onUsernameChanged,
    required this.onPinDigitChanged,
    required this.onConfirmPinDigitChanged,
    required this.onTogglePinVisibility,
    required this.onToggleConfirmPinVisibility,
    required this.getPinDigitAt,
    required this.getConfirmPinDigitAt,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Username
        Row(
          children: [
            B3Medium(
              text: 'Desired username*',
              color: AppColors.brandNeutral900,
            ),
            const SizedBox(width: 6),
            SvgPicture.asset(
              AppIcons.infoIcon,
              width: 16,
              height: 16,
              colorFilter: const ColorFilter.mode(
                AppColors.brandNeutral600,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: username,
          hasClearTextButton: true,
          onTextChanged: onUsernameChanged,
        ),
        const SizedBox(height: 20),

        Container(height: 1, color: AppColors.brandNeutral300),
        const SizedBox(height: 20),

        // PIN Label
        Row(
          children: [
            B3Medium(
              text: 'Desired PIN*',
              color: AppColors.brandNeutral900,
            ),
            const SizedBox(width: 6),
            SvgPicture.asset(
              AppIcons.infoIcon,
              width: 16,
              height: 16,
              colorFilter: const ColorFilter.mode(
                AppColors.brandNeutral600,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        _buildOtpRow(
          context: context,
          values: List.generate(4, (i) => getPinDigitAt(i)),
          obscure: obscurePin,
          onChanged: onPinDigitChanged,
        ),

        const SizedBox(height: 20),

        // Confirm PIN Label
        B3Medium(
          text: 'Confirm PIN*',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),

        _buildOtpRow(
          context: context,
          values: List.generate(4, (i) => getConfirmPinDigitAt(i)),
          obscure: obscureConfirmPin,
          onChanged: onConfirmPinDigitChanged,
        ),

        const SizedBox(height: 16),

        // Show/Hide
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            GestureDetector(
              onTap: onTogglePinVisibility,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  B4Medium(
                    text: obscurePin ? 'Show' : 'Hide',
                    color: AppColors.brandPrimary600,
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    obscurePin
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                    size: 16,
                    color: AppColors.brandPrimary600,
                  ),
                ],
              ),
            ),
          ],
        ),

        if (pinErrorMessage != null) ...[
          const SizedBox(height: 8),
          B4Regular(
            text: pinErrorMessage!,
            color: AppColors.error,
          ),
        ],
      ],
    );
  }

  Widget _buildOtpRow({
    required BuildContext context,
    required List<String> values,
    required bool obscure,
    required Function(int, String) onChanged,
  }) {
    return Row(
      children: List.generate(4, (index) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: index < 3 ? 12 : 0),
            child: TextField(
              key: ValueKey('otp_$index'),
              onChanged: (value) {
                if (value.length > 1) {
                  value = value.substring(value.length - 1);
                }

                onChanged(index, value);

                if (value.isNotEmpty && index < 3) {
                  FocusScope.of(context).nextFocus();
                } else if (value.isEmpty && index > 0) {
                  FocusScope.of(context).previousFocus();
                }
              },
              maxLength: 1,
              obscureText: obscure,
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                counterText: '',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: pinErrorMessage != null
                        ? AppColors.error
                        : AppColors.brandNeutral300,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: pinErrorMessage != null
                        ? AppColors.error
                        : AppColors.brandNeutral300,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide(
                    color: pinErrorMessage != null
                        ? AppColors.error
                        : AppColors.brandPrimary600,
                    width: 2,
                  ),
                ),
              ),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              controller: TextEditingController(text: values[index])
                ..selection =
                    TextSelection.collapsed(offset: values[index].length),
            ),
          ),
        );
      }),
    );
  }
}
