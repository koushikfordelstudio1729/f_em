import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/custom_navbar/custom_navbar.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/password_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_downloadPasswordProvider.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/widgets/kyc_application_coustom_buttomSheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class SetDownloadPasswordPage extends ConsumerStatefulWidget {
  const SetDownloadPasswordPage({super.key});

  @override
  ConsumerState<SetDownloadPasswordPage> createState() =>
      _SetDownloadPasswordPageState();
}

class _SetDownloadPasswordPageState
    extends ConsumerState<SetDownloadPasswordPage> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(setDownloadPasswordViewmodelProvider);
    final viewmodel = ref.watch(setDownloadPasswordViewmodelProvider.notifier);

    return Scaffold(
        backgroundColor: AppColors.brandPrimary100,
        body: SafeArea(
          child: Container(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HomeHeaderWidget(),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 16),
                        GestureDetector(
                          onTap: () => Navigator.of(context).pop(),
                          behavior: HitTestBehavior.opaque,
                          child: SvgPicture.asset(
                            AppIcons.leftArrowIcon,
                            width: 24,
                            height: 24,
                          ),
                        ),
                        const SizedBox(height: 16),
                        H1Medium(
                          text: 'Set password to download',
                          color: AppColors.brandNeutral900,
                        ),
                        const SizedBox(height: 12),
                        B3Medium(
                          text:
                              'Create your Password to download your certificate once '
                              'it’s approved by eMudhra CA. This password will also be '
                              'shared with you via SMS and email.',
                          color: AppColors.brandNeutral600,
                        ),
                        const SizedBox(height: 24),
                        const Divider(color: AppColors.brandNeutral300),
                        const SizedBox(height: 24),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: ShapeDecoration(
                            color: AppColors.brandSecondary50,
                            shape: AppBorders.dashedBorder(
                              dashWidth: 8.0,
                              dashSpace: 6.0,
                              strokeWidth: 1.0,
                              color: AppColors.brandSecondary300,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: B4Medium(
                            text:
                                'This password is to download the certificate.',
                            color: AppColors.brandNeutral600,
                          ),
                        ),
                        const SizedBox(height: 24),
                        B3Medium(
                          text: 'Enter password*',
                          color: AppColors.brandNeutral900,
                        ),
                        const SizedBox(height: 8),
                        PasswordTextFieldWidget(
                          initialText: state.password,
                          hintText: 'Enter password',
                          showVisibilityToggle: true,
                          enableValidation: true,
                          onTextChanged: (text) {
                            _passwordController.text = text;
                            viewmodel.setPassword(text);
                          },
                        ),
                        const SizedBox(height: 24),
                        B3Medium(
                          text: 'Re-enter password*',
                          color: AppColors.brandNeutral900,
                        ),
                        const SizedBox(height: 8),
                        PasswordTextFieldWidget(
                          initialText: state.confirmPassword,
                          hintText: 'Re-enter password',
                          showVisibilityToggle: true,
                          enableValidation: false,
                          onTextChanged: (text) {
                            _confirmController.text = text;
                            viewmodel.setConfirmPassword(text);
                          },
                        ),
                        if (!state.passwordsMatch &&
                            state.confirmPassword.isNotEmpty)
                          const Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Text(
                              'The passwords do not match',
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.stateRed600,
                              ),
                            ),
                          ),
                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),

                // Bottom fixed button + footer
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SolidButtonWidget(
                        label: 'Set Password',
                        isEnabled: state.canSubmit,
                        onPressed: () {
                          openCustomBottomSheet(
                            context: context,
                            child: KycApplicationCoustomButtomsheet(
                              imageAsset: AppImages.iconParkSuccess,
                              title: 'Password set successfully',
                              description:
                                  'This password will soon be shared with you \n via SMS and email.',
                              buttonLabel: 'Okay',
                              onButtonPressed: () {
                                context.pop();
                                context.go('/kyc-application');
                              },
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 8),
                      const FooterWidget(),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ));
  }
}
