import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/signup_page/app/providers/signup_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../login_page/app/providers/login_page_provider.dart';

class SignUpFooterWidget extends ConsumerWidget {
  const SignUpFooterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Container(
                height: 1.0,
                color: AppColors.brandNeutral200,
              ),
            ),
            const SizedBox(width: 12.0),
            B4Bold(
              text: AppLocalizations.of(context)?.or_sign_up_using ?? 'Or sign up using',
              color: AppColors.brandNeutral400,
            ),
            const SizedBox(width: 12.0),
            Expanded(
              child: Container(
                height: 1.0,
                color: AppColors.brandNeutral200,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20.0),
        Row(
          mainAxisSize: MainAxisSize.max,
          children: [
            Expanded(
              child: OutlinedButtonWidget(
                label: AppLocalizations.of(context)?.google ?? 'Google',
                onPressed: ref.watch(signupPageProvider).isLoading
                    ? null
                    : () => ref
                        .read(signupPageProvider.notifier)
                        .signUpWithGoogle( context, ref),
                iconPath: AppIcons.googleIcon,
                borderColor: AppColors.brandNeutral300,
                labelColor: AppColors.brandNeutral600,
              ),
            ),
            const SizedBox(
              width: 12.0,
            ),
            Expanded(
              child: OutlinedButtonWidget(
                label: AppLocalizations.of(context)?.office_365 ?? 'Office 365',
                labelColor: AppColors.brandNeutral600,
                iconPath: AppIcons.officeIcon,
                borderColor: AppColors.brandNeutral300,
                onPressed: ref.watch(signupPageProvider).isLoading
                    ? null
                    : () => ref
                        .read(signupPageProvider.notifier)
                        .signUpWithMicrosoft(context, ref),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
