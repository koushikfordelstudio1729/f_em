import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/signup_page/app/providers/signup_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class VerifyEmailComponent extends ConsumerWidget {
  const VerifyEmailComponent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(signupPageProvider);

    return Padding(
      padding: const EdgeInsetsDirectional.only(
          start: 16.0, end: 16.0, top: 16.0, bottom: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 125.0,
            child: SvgPicture.asset('assets/images/verifyEmail.svg'),
          ),
          const SizedBox(height: 25.0),
          H2Medium(text:AppLocalizations.of(context)?.verify_your_email_address ?? 'Verify your email address'),
          const SizedBox(height: 4.0),
          B3Medium(
            text: AppLocalizations.of(context)?.weve_sent_you_an_email_confirmation_to_you_at ?? 'We’ve sent you an email confirmation to you at:',
            color: AppColors.brandNeutral600,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              B3Bold(text: state.user.email!),
              const SizedBox(width: 2.0),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: SvgPicture.asset(
                  AppIcons.editIcon,
                  width: 18,
                  height: 18,
                  colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12.0),
          GestureDetector(
            onTap: () {},
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 13.0),
              child: H4Medium(
                text: AppLocalizations.of(context)?.resend_mail ?? 'Resend mail',
                color: AppColors.brandPrimary600,
              ),
            ),
          )
        ],
      ),
    );
  }
}
