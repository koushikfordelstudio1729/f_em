import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/login_page/app/providers/change_page_provider.dart';
import 'package:em_signer_flutter/pages/login_page/app/providers/login_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../commons/components/textfield/domain/entities/validation_message_entity.dart';
import '../../../../../commons/constants/app_icons.dart';
import '../../../../profile_page/app/viewmodels/account_details_viewmodels/change_password_textfeild_viewmodel.dart';
import '../../../../profile_page/app/views/account_details_widgets/change_password_textfeild.dart';

final showValidationLoaderProvider = StateProvider<bool>((ref) => false);

class ChangePasswordWhileLoginPage extends ConsumerWidget {
  const ChangePasswordWhileLoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(loginPageProvider);
    final changeViewModel = ref.watch(changePasswordTextfieldProvider.notifier);
    final changeState = ref.watch(changePasswordTextfieldProvider);
    late String new_password;
    final showValidationLoader = ref.watch(showValidationLoaderProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: SvgPicture.asset(
                    AppIcons.leftArrowIcon,
                    width: 24.0,
                    height: 24.0,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsetsDirectional.only(
                    start: 16.0, end: 16.0, top: 40.0, bottom: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    H1Medium(
                      text: AppLocalizations.of(context)?.change_password ??
                          'Change password',
                    ),
                    const SizedBox(height: 4),
                    B3Medium(
                      text: AppLocalizations.of(context)
                              ?.as_an_extra_security_measure_weve_asked_you_to_set_a_new_password_for_your_account ??
                          'As an extra security measure, we\'ve asked you to set a new password for your account',
                      color: AppColors.brandNeutral600,
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            B3Medium(
                                text: AppLocalizations.of(context)
                                        ?.new_password ??
                                    'New password'),
                            const SizedBox(height: 8),
                            ChangePasswordTextfeild(
                              onTextChanged: (newpassword) {
                                changeViewModel.fetchPasswordSettings(
                                    state.loginEntity.emailId!, context);
                                changeViewModel.updateNewPassword(newpassword);
                              },
                            ),
                            const SizedBox(height: 20),
                            B3Medium(
                                text: AppLocalizations.of(context)
                                        ?.reenter_password ??
                                    'Re-enter password'),
                            const SizedBox(height: 8),
                            ChangePasswordTextfeild(
                              onTextChanged: (confirmPassword) async {
                                final newPassword =
                                    changeViewModel.getNewPassword();
                                final confirmLength = confirmPassword.length;
                                final newLength = newPassword.length;

                                if (confirmLength == newLength) {
                                  changeViewModel
                                      .validateConfirmPassword(confirmPassword);
                                  ChangePasswordTextfeildViewmodel
                                          .validationMessages =
                                      changeViewModel.isConfirmPasswordValid();

                                  ref
                                      .read(
                                          showValidationLoaderProvider.notifier)
                                      .state = true;
                                  await Future.delayed(
                                      const Duration(seconds: 5));
                                  ref
                                      .read(
                                          showValidationLoaderProvider.notifier)
                                      .state = false;
                                }
                                ChangePasswordTextfeildViewmodel
                                        .validationMessages =
                                    changeViewModel.isConfirmPasswordValid();
                              },
                            ),
                            const SizedBox(height: 16),
                            if (showValidationLoader)
                              const BackdropLoader()
                            else
                              buildValidationMessages(ref
                                  .watch(changePasswordTextfieldProvider)
                                  .validationMessages),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    if (!showValidationLoader && changeViewModel.isFormValid())
                      SizedBox(
                        width: double.infinity,
                        child: SolidButtonWidget(
                          label: AppLocalizations.of(context)?.confirm_login ??
                              'Confirm & Login',
                          onPressed: () {
                            changeViewModel.submitChangepwdRequest(
                                ref, context);
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
            if (state.isLoading) const BackdropLoader(),
          ],
        ),
      ),
    );
  }

  Widget buildValidationMessages(List<ValidationMessage> messages) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: messages.map((message) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              message.iconPath,
              height: 16.0,
              width: 16.0,
              colorFilter: ColorFilter.mode(
                message.color,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 4.0),
            Flexible(
              child: B4Medium(
                text: message.message,
                color: message.color,
                softWrap: true,
                overflow: TextOverflow.visible,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
