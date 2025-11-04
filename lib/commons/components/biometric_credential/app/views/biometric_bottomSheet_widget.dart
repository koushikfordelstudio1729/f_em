import 'package:em_signer_flutter/commons/components/biometric_credential/app/provider/biometric_provider.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/text_button_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/info_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:em_signer_flutter/pages/login_page/app/providers/login_page_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/account_details_providers/account_detials_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class BiometricBottomsheetWidget extends ConsumerWidget {
  const BiometricBottomsheetWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loginState = ref.watch(loginPageProvider);
    final email = loginState.loginEntity.emailId;
    final password = loginState.loginEntity.password;

    return Container(
      width: double.maxFinite,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 124.0,
            child: SvgPicture.asset(AppIcons.biometricIcon),
          ),
          const SizedBox(height: 25.0),
          H2Medium(text: 'Enable Biometric/Face ID'),
          const SizedBox(height: 4.0),
          B3Medium(
            text: 'Fast and easy access to your account',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 17.0),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: "Yes, enable",
              onPressed: () async {
                if (email == null || password == null) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Email or password missing')),
                  );
                  Navigator.pop(context, false);
                  return;
                }

                final success = await _updateBiometricWithCredentials(
                  context,
                  ref,
                  email,
                  password,
                );

                Navigator.pop(context, success);
              },
            ),
          ),
          const SizedBox(height: 4),
          SizedBox(
            width: double.infinity,
            child: TextButtonWidget(
              label: "No, I'll do it later",
              labelColor: AppColors.brandPrimary600,
              onPressed: () => Navigator.pop(context, false),
            ),
          )
        ],
      ),
    );
  }

  // Helper method to update biometric with credentials
  Future<bool> _updateBiometricWithCredentials(
    BuildContext context,
    WidgetRef ref,
    String email,
    String password,
  ) async {
    try {
      final biometricViewModel = ref.read(accountDetailsProvider.notifier);
      final isAvailable =
          await biometricViewModel.authenticateUserWithBiometrics(context);

      if (!isAvailable) {
        ScaffoldMessenger.of(context).showSnackBar(
          const InfoSnackbarWidget(
                  message:
                      'Biometric authentication not available on this device')
              .createSnackBar(),
        );
        return false;
      }

      // Store the credentials with biometric
      final storeSuccess = await ref
          .read(biometricProvider.notifier)
          .storeCredential(email, password);

      if (storeSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(const SuccessSnackbarWidget(
                message: 'Biometric authentication enabled successfully')
            .createSnackBar());
        return true;
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const ErrorSnackbarWidget(
                  message: 'Biometric authentication failed or unavailable.')
              .createSnackBar(),
        );

        return false;
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        ErrorSnackbarWidget(message: 'Error enabling biometric: $e')
            .createSnackBar(),
      );
      return false;
    }
  }
}
