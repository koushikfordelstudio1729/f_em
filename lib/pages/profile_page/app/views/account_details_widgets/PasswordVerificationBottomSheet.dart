import 'package:em_signer_flutter/commons/components/biometric_credential/app/provider/biometric_provider.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/account_details_providers/password_verification_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/account_details_widgets/change_password_textfeild.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class PasswordVerificationBottomSheet extends ConsumerStatefulWidget {
  final String email;
  const PasswordVerificationBottomSheet({super.key, required this.email});

  @override
  ConsumerState<PasswordVerificationBottomSheet> createState() =>
      _PasswordVerificationBottomSheetState();
}

class _PasswordVerificationBottomSheetState
    extends ConsumerState<PasswordVerificationBottomSheet> {
  String _password = '';
  bool _isLoading = false;
  String _errorMessage = '';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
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

    final passwordVerified = await ref
        .read(passwordVerificationProvider.notifier)
        .verify(widget.email, _password);

    if (!passwordVerified) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Invalid password';
      });
      return;
    }

    // Now perform biometric authentication
    final biometricViewModel = ref.read(biometricProvider.notifier);
    final isBiometricAuthenticated =
        await biometricViewModel.authenticateUserWithBiometrics(context);

    if (!isBiometricAuthenticated) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const ErrorSnackbarWidget(
                message: 'Biometric authentication failed or unavailable.')
            .createSnackBar(),
      );
      return;
    }

    // Store credential if biometric auth successful
    final storeSuccess =
        await biometricViewModel.storeCredential(widget.email, _password);

    if (storeSuccess) {
      if (mounted) {
        Navigator.pop(context, true);
        ScaffoldMessenger.of(context).showSnackBar(const SuccessSnackbarWidget(
                message: 'Biometric authentication enabled successfully')
            .createSnackBar());
      }
    } else {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Failed to enable biometric authentication';
      });
    }
  }
}
