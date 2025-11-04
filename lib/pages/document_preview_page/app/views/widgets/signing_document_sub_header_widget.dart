import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/document_selection_button_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/e_stamping_form_bottomsheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/merge_document_bottomsheet_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class SigningDocumentSubHeaderWidget extends ConsumerWidget {
  final GlobalKey selectionKey;

  const SigningDocumentSubHeaderWidget({
    super.key,
    required this.selectionKey,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final previewState = ref.watch(documentPreviewPageProvider);
    final globalEnvelope = ref.watch(globalEnvelopeProvider);
    final documents = globalEnvelope.envelope.documents ?? [];

    return Column(
      children: [
        Container(
          width: double.maxFinite,
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
          decoration: const BoxDecoration(
            color: AppColors.white,
            boxShadow: [
              BoxShadow(
                color: Color.fromRGBO(28, 100, 242, 0.04),
                offset: Offset(0, 8),
                blurRadius: 12,
                spreadRadius: 0,
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: DocumentSelectionButtonWidget(
                  documents: documents,
                  buttonKey: selectionKey,
                ),
              ),
              const SizedBox(width: 12),
              Container(
                width: 1,
                height: 21,
                color: AppColors.brandNeutral300,
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  openCustomBottomSheet(
                    context: context,
                    child: const EStampingFormBottomsheet(),
                  );
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SvgPicture.asset(
                      AppIcons.stampIcon,
                      width: 20,
                      height: 20,
                    ),
                    if (previewState.eStampingEnabled)
                      Positioned(
                        top: -1.5,
                        right: 0,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: AppColors.brandSecondary500,
                          ),
                        ),
                      )
                  ],
                ),
              ),
              const SizedBox(width: 12),
              GestureDetector(
                onTap: () {
                  openCustomBottomSheet(
                    context: context,
                    child: const MergeDocumentsBottomSheetContent(),
                  );
                  // Reset the merge indicator after opening the bottom sheet
                  ref
                      .read(globalEnvelopeProvider.notifier)
                      .clearMergedDocuments();
                },
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    SvgPicture.asset(
                      AppIcons.mergeIcon,
                      width: 20,
                      height: 20,
                    ),
                    if (globalEnvelope.hasMergedDocuments)
                      Positioned(
                        top: -1.5,
                        right: 0,
                        child: Container(
                          width: 8,
                          height: 8,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(16),
                            color: Colors.red, // Red indicator color
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
