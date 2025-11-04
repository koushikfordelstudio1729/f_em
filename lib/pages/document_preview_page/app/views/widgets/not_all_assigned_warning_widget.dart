import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NotAllAssignedWarningWidget extends ConsumerWidget {
  const NotAllAssignedWarningWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final previewViewModel = ref.read(documentPreviewPageProvider.notifier);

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
              AppImages.notAllAssigned,
              height: 125,
            ),
          ),
          // Title
          H2Medium(
            text: 'Not all signers assigned!',
            color: AppColors.brandNeutral900,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          // Description
          B3Medium(
            text:
                'Some participants in this workflow don\'t have a signature placeholder on the document.',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),

          B3Medium(
            text:
                'They will instead be added as reviewers. Do you want to proceed?',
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
                  label: 'Yes, Proceed',
                  onPressed: () {
                    previewViewModel.convertSignersToReviewers(context, ref);
                    Navigator.pop(context);
                    previewViewModel.handlePreviewProceedClick(context, ref);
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
