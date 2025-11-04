import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EmptySigningDocumentWidget extends StatelessWidget {
  const EmptySigningDocumentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16.0),
      child: Container(
        width: double.maxFinite,
        padding: const EdgeInsets.all(12),
        decoration: ShapeDecoration(
          color: AppColors.brandSecondary50,
          shape: AppBorders.dashedBorder(
            dashWidth: 8.0,
            dashSpace: 6.0,
            strokeWidth: 1.0,
            color: AppColors.brandSecondary300,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppImages.noEnvelopesToSign,
              height: 52,
            ),
            const SizedBox(height: 10.0),
            B2Bold(text: AppLocalizations.of(context)?.no_envelopes_to_sign ?? 'No envelopes to sign'),
            const SizedBox(height: 4),
            B4Medium(
              text: AppLocalizations.of(context)?.well_let_you_when_your_signature_is_needed ?? 'We’ll let you when your signature is needed',
              color: AppColors.brandNeutral600,
            ),
          ],
        ),
      ),
    );
  }
}
