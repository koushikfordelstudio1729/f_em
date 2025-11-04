import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/account_details_providers/password_verification_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/account_details_widgets/change_password_textfeild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PasswordVerificationDialog extends ConsumerStatefulWidget {
  final String email;
  const PasswordVerificationDialog({super.key, required this.email});

  @override
  ConsumerState<PasswordVerificationDialog> createState() =>
      _PasswordVerificationDialogState();

  static Future<bool?> show(BuildContext context, String email) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (context) => PasswordVerificationDialog(email: email),
    );
  }
}

class _PasswordVerificationDialogState
    extends ConsumerState<PasswordVerificationDialog> {
  String _password = '';
  bool _isLoading = false;
  String _errorMessage = '';

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppIcons.lockIcon,
              width: 48,
              height: 48,
              colorFilter: const ColorFilter.mode(
                AppColors.brandPrimary600,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 16),
            H3Medium(text: 'Verify Password'),
            const SizedBox(height: 8),
            B3Medium(
              text: 'Enter your password to enable biometric authentication',
              color: AppColors.brandNeutral600,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ChangePasswordTextfeild(
              initialText: '',
              isCurrentPasswordWidget: true,
              onTextChanged: (value) {
                setState(() {
                  _errorMessage = '';
                  _password = value;
                });
              },
            ),
            if (_errorMessage.isNotEmpty) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  SvgPicture.asset(
                    AppIcons.warningIcon,
                    width: 16,
                    height: 16,
                    colorFilter: const ColorFilter.mode(
                      AppColors.stateRed500,
                      BlendMode.srcIn,
                    ),
                  ),
                  const SizedBox(width: 4),
                  B4Medium(
                    text: _errorMessage,
                    color: AppColors.stateRed500,
                  ),
                ],
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: SolidButtonWidget(
                label: "Verify",
                isLoading: _isLoading,
                onPressed: _isLoading ? null : _verifyPassword,
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: _isLoading
                    ? null
                    : () {
                        Navigator.pop(context, false);
                      },
                child: const Text(
                  'Cancel',
                  style: TextStyle(color: AppColors.brandPrimary600),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Future<void> _verifyPassword() async {
    if (_password.isEmpty) {
      setState(() {
        _errorMessage = 'Please enter your password';
      });
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    final result = await ref
        .read(passwordVerificationProvider.notifier)
        .verify(widget.email, _password);

    if (result) {
      if (mounted) Navigator.pop(context, true);
    } else {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Invalid password';
      });
    }
  }
}
