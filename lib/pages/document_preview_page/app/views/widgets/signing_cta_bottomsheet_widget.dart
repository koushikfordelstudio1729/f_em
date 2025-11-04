import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/signature_type_bottomsheet_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SignEnvelopeBottomSheet extends StatelessWidget {
  final FlowType flowType;
  const SignEnvelopeBottomSheet(
      {super.key, this.flowType = FlowType.initiationFlow});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(12),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Center aligned illustration
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 25),
            child: SvgPicture.asset(
              AppImages.signingCta,
              width: 160,
              height: 160,
            ),
          ),
          // Title
          H2Medium(
            text: AppLocalizations.of(context)?.please_sign_the_envelope ??
                'Please sign the envelope',
            color: AppColors.brandNeutral900,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          // Description
          B3Medium(
            text: AppLocalizations.of(context)
                    ?.as_the_first_signer_add_your_signature_to_proceed_with_further_steps ??
                'As the first signer, add your signature to proceed with further steps.',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          // Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: AppLocalizations.of(context)?.cancel ?? 'Cancel',
                  onPressed: () => Navigator.pop(context),
                  labelColor: AppColors.brandNeutral900,
                  borderColor: AppColors.brandNeutral900,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SolidButtonWidget(
                  label: AppLocalizations.of(context)?.add_signature ??
                      'Add signature',
                  onPressed: () {
                    // Handle add signature action
                    Navigator.pop(context);
                    openCustomBottomSheet(
                      context: context,
                      child: SignatureTypeBottomSheet(
                        shouldOpenAddSignature: true,
                        flowType: flowType,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          // Add extra padding at the bottom for safe area
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
