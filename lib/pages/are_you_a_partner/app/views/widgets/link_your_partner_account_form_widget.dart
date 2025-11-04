import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/password_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/are_you_a_partner/app/providers/link_your_partner_account_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LinkYourPartnerAccountForm extends ConsumerWidget {
  const LinkYourPartnerAccountForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(linkYourPartnerAccountProvider.notifier);
    final state = ref.watch(linkYourPartnerAccountProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: B3Medium(
            text: 'Partner ID*',
            color: AppColors.brandNeutral900,
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: NumericTextfieldWidget(
            hintText: 'Enter partner ID',
            initialText: state.partnerId,
            onTextChanged: viewModel.updatePartnerId,
          ),
        ),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              B3Medium(
                text: 'Password*',
                color: AppColors.brandNeutral900,
              ),
              const SizedBox(width: 10),
              SvgPicture.asset(
                AppIcons.infoIcon,
                width: 16,
                height: 16,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral600,
                  BlendMode.srcIn,
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PasswordTextFieldWidget(
                initialText: state.password,
                hintText: 'Enter password',
                showVisibilityToggle: true,
                enableValidation: false,
                onTextChanged:(pass) => viewModel.updatePassword(pass),
              ),
              if (!state.isPasswordValid)
                Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.infoIcon,
                        width: 16,
                        height: 16,
                        colorFilter: const ColorFilter.mode(
                          AppColors.stateRed600,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 4),
                      B4Medium(
                        text: 'The passwords do not match',
                        color: AppColors.stateRed600,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GestureDetector(
            onTap: () => viewModel.handleForgotPassword(),
            child: B3Medium(
              text: 'Forgot password?',
              color: AppColors.brandPrimary600,
            ),
          ),
        ),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'Link account',
              isEnabled: viewModel.isFormValid(),
              isLoading: state.isLoading,
              onPressed: () => viewModel.handleListAccount(),
            ),
          ),
        ),
      ],
    );
  }
}
