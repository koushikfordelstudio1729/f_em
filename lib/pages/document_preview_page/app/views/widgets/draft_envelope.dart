import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/participant_color_handler.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class DraftEnvelope extends ConsumerWidget {
  const DraftEnvelope({super.key});

  Future<void> _resetAllStates(WidgetRef ref) async {
    await Future.microtask(() {
      ref.invalidate(docInitiationPageProvider);
      ref.invalidate(globalEnvelopeProvider);
      ref.invalidate(documentPreviewPageProvider);
      ref.invalidate(signatureProvider);
      ref.invalidate(userSignatureProvider);
      ref.invalidate(pdfViewerProvider);
      ParticipantColorManager.resetColors();
    });
  }

  Future<void> _handleDiscard(BuildContext context, WidgetRef ref) async {
    try {
      Navigator.of(context).pop();

      await _resetAllStates(ref);

      await ref.read(documentPreviewPageProvider.notifier).discardEnvelope();

      if (context.mounted) {
        ref.read(bottomNavProvider).onHomePressed(context);
      }
    } catch (e) {
      print('Error discarding envelope: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error discarding envelope')),
        );
      }
    }
  }

  Future<void> _handleSaveAsDraft(BuildContext context, WidgetRef ref) async {
    try {
      final documentPreviewViewModel =
          ref.read(documentPreviewPageProvider.notifier);
      final isSaved = await documentPreviewViewModel.saveAsDraft(ref, context);

      if (isSaved && context.mounted) {
        Navigator.of(context).pop();

        await _resetAllStates(ref);

        if (context.mounted) {
          Future.delayed(const Duration(milliseconds: 50), () {
            if (context.mounted) {
              ref.read(bottomNavProvider).onHomePressed(context);
            }
          });
        }
      }
    } catch (e) {
      print('Error saving draft in handleSaveDraft: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Error saving draft')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final documentPreviewState = ref.watch(documentPreviewPageProvider);

    return Stack(
      children: [
        Container(
          width: double.maxFinite,
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 29),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 124.0,
                child: SvgPicture.asset(
                  AppIcons.draftEnvelopeIcon,
                ),
              ),
              const SizedBox(height: 25.0),
              H2Medium(text: 'Save envelope as draft?'),
              const SizedBox(height: 4.0),
              B3Medium(
                text: 'Saved drafts can be accessed anytime from the',
                color: AppColors.brandNeutral600,
              ),
              B3Medium(
                text: ' homepage or envelope section.',
                color: AppColors.brandNeutral600,
              ),
              const SizedBox(height: 40.0),
              Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  Expanded(
                    child: OutlinedButtonWidget(
                      label: 'Discard Envelope',
                      onPressed: () => _handleDiscard(context, ref),
                      labelColor: AppColors.brandNeutral900,
                      borderColor: AppColors.brandNeutral900,
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  Expanded(
                    child: SolidButtonWidget(
                      label: "Save as Draft",
                      onPressed: () => _handleSaveAsDraft(context, ref),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        if (documentPreviewState.isLoading)
          const Positioned.fill(child: BackdropLoader()),
      ],
    );
  }
}
