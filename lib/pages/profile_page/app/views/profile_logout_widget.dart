import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hive/hive.dart';

import '../../../../commons/components/biometric_credential/app/provider/biometric_provider.dart';
import '../../../../commons/components/biometric_credential/app/viewmodel/biometric_state.dart';

class ProfileLogoutWidget extends ConsumerWidget {
  const ProfileLogoutWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SingleChildScrollView(
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.4,
          minHeight: MediaQuery.of(context).size.height * 0.33,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  AppImages.image233,
                  width: MediaQuery.of(context).size.width *
                      0.3, // Responsive width
                  height: MediaQuery.of(context).size.width *
                      0.35, // Responsive height
                  fit: BoxFit.contain,
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                H2Medium(
                  text: 'Are you sure you want to log out?',
                  color: AppColors.brandNeutral900,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.03),
            _cta_logout_widget(context, ref),
          ],
        ),
      ),
    );
  }

  Widget _cta_logout_widget(BuildContext context, WidgetRef ref) {
    return ConstrainedBox(
      constraints: const BoxConstraints(),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButtonWidget(
              borderColor: AppColors.brandNeutral900,
              labelColor: AppColors.brandNeutral900,
              label: 'Cancel',
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          const SizedBox(
            width: 12.0,
          ),
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                // Hive.box('settings').delete('isBiometricEnabled');
                ref.read(authProvider.notifier).logout();
                ref.read(biometricProvider.notifier).resetBiometricState();
                ref.invalidate(biometricProvider);
                // ref.read(biometricProvider.notifier).setBiometricEnabled(false);
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                  disabledBackgroundColor: AppColors.brandPrimary300,
                  backgroundColor: AppColors.stateRed600,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  minimumSize: const Size.fromHeight(48),
                  maximumSize: const Size.fromHeight(48)),
              child: H4Medium(
                text: 'Log out',
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
