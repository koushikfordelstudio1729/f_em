import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class EnvelopeSignedBottomsheet extends ConsumerWidget {
  const EnvelopeSignedBottomsheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
          start: 16.0, end: 16.0, top: 16.0, bottom: 6.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 124.0,
            child: SvgPicture.asset(AppImages.envelopeSignedImage),
          ),
          const SizedBox(height: 25.0),
          H2Medium(
              text: AppLocalizations.of(context)?.envelope_signed ??
                  'Envelope Signed'),
          const SizedBox(height: 4.0),
          B3Medium(
            text: AppLocalizations.of(context)
                    ?.envelope_has_been_sent_for_the_participants_to ??
                'Envelope has been sent for the participants to ',
            color: AppColors.brandNeutral600,
          ),
          B3Medium(
            text: AppLocalizations.of(context)?.review_and_sign ??
                'review and sign',
            color: AppColors.brandNeutral600,
          ),
          const SizedBox(height: 40.0),
          SizedBox(
            width: double.maxFinite,
            child: SolidButtonWidget(
                label: AppLocalizations.of(context)?.go_to_home ?? 'Go to home',
                onPressed: () {
                  ref.refresh(homePageDatasourceProvider);
                  ref.invalidate(documentSigningPageProvider);
                  ref.invalidate(signatureProvider);
                  ref.invalidate(userSignatureProvider);
                  // ref.
                  ref.read(bottomNavProvider).onHomePressed(context);
                }),
          ),
        ],
      ),
    );
  }
}
