import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class EnvelopeInitiationConfirmBottomsheet extends ConsumerWidget {
  final InitiationType initiationType;
  const EnvelopeInitiationConfirmBottomsheet({
    super.key,
    this.initiationType = InitiationType.initiation,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = AppLocalizations.of(context);

    String getMessage() {
      switch (initiationType) {
        case InitiationType.initiation:
          return localizations?.envelope_initiated ?? 'Envelope Initiated';
        case InitiationType.signing:
          return 'Envelope signed ';
        case InitiationType.reviewing:
          return 'Envelope reviewed ';
        case InitiationType.initiationAndSigning:
          return 'Envelope signed and initiated';
        case InitiationType.initiationAndReviewing:
          return 'Envelope reviewed and initiated';
      }
    }

    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: 16.0,
        end: 16.0,
        top: 16.0,
        bottom: 6.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 125.0,
            child: SvgPicture.asset(AppImages.envelopeInitiated),
          ),
          const SizedBox(height: 25.0),
          H2Medium(
            // text: message,
            text: getMessage(),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4.0),
          if (!(initiationType == InitiationType.signing ||
              initiationType == InitiationType.reviewing))
            B3Medium(
              text: localizations
                      ?.envelope_has_been_sent_for_the_participants_to_review_and_sign ??
                  'Envelope has been sent for the participants to review or sign',
              color: AppColors.brandNeutral600,
              textAlign: TextAlign.center,
            ),
          const SizedBox(height: 40.0),
          SizedBox(
            width: double.maxFinite,
            child: SolidButtonWidget(
              label: localizations?.go_to_home ?? 'Go to home',
              onPressed: () {
                ref.invalidate(signatureProvider);
                ref.invalidate(globalEnvelopeProvider);
                ref.invalidate(docInitiationPageProvider);
                ref.invalidate(userSignatureProvider);
                ref.invalidate(documentPreviewPageProvider);
                ref.read(bottomNavProvider).onHomePressed(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}
