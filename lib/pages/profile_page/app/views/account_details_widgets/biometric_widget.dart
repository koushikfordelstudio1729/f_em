import 'package:em_signer_flutter/commons/components/biometric_credential/app/provider/biometric_provider.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class BiometricWidget extends ConsumerWidget {
  const BiometricWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final biometricState = ref.watch(biometricProvider);
    final profileState = ref.watch(profileDataProvider);
    final email = profileState.profileDetailsEntity?.emailId ?? '';

    return Container(
      height: 104,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.brandNeutral200, width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 32, 12, 32),
            child: SvgPicture.asset(
              AppIcons.fingerprintIcon,
              colorFilter: const ColorFilter.mode(
                  AppColors.brandPrimary600, BlendMode.srcIn),
            ),
          ),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                H4Medium(
                  text: 'Biometric/ Face ID login',
                  color: AppColors.brandNeutral900,
                ),
                const SizedBox(height: 4),
                B4Medium(
                  text:
                      'Use your fingerprint or face for quick, easy access to your account',
                  color: AppColors.brandNeutral500,
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Switch(
              value: biometricState.isEnabled ?? false,
              onChanged: (value) async {
                if (email.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('User email not found.')),
                  );
                  return;
                }

                final viewModel = ref.read(biometricProvider.notifier);

                if (biometricState.isEnabled == true) {
                  // Disable biometric
                  final result = await viewModel.deleteCredential();
                  ScaffoldMessenger.of(context).showSnackBar(
                    result
                        ? const SuccessSnackbarWidget(
                                message:
                                    'Biometric/ Face ID option has been disabled')
                            .createSnackBar()
                        : const ErrorSnackbarWidget(
                                message:
                                    'Failed to disable Biometric/ Face ID option. Please try again.')
                            .createSnackBar(),
                  );
                  ref.invalidate(biometricProvider);
                } else {
                  // Enable biometric: prompt device auth
                  final isAuthenticated =
                      await viewModel.authenticateUserWithBiometrics(context);
                  if (!isAuthenticated) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const ErrorSnackbarWidget(
                              message:
                                  'Biometric authentication failed or unavailable.')
                          .createSnackBar(),
                    );
                    return;
                  }

                  // Store credential (username only)
                  final storeSuccess =
                      await viewModel.storeCredential(email, '');
                  ScaffoldMessenger.of(context).showSnackBar(
                    storeSuccess
                        ? const SuccessSnackbarWidget(
                                message:
                                    'Biometric/ Face ID option has been enabled')
                            .createSnackBar()
                        : const ErrorSnackbarWidget(
                                message:
                                    'Failed to enable Biometric/ Face ID option. Please try again.')
                            .createSnackBar(),
                  );
                  ref.invalidate(biometricProvider);
                }
              },
              dragStartBehavior: DragStartBehavior.start,
              activeTrackColor: AppColors.stateGreen700,
              activeColor: AppColors.white,
              inactiveThumbColor: AppColors.brandNeutral300,
            ),
          ),
        ],
      ),
    );
  }
}
