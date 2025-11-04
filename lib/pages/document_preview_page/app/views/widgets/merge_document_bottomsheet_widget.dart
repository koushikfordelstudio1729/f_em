import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/viewmodels/signing_document_preview_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/available_document_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class MergeDocumentsBottomSheetContent extends ConsumerWidget {
  const MergeDocumentsBottomSheetContent({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(documentPreviewPageProvider.notifier);
    final state = ref.watch(documentPreviewPageProvider);
    final pdfState = ref.watch(pdfViewerProvider);
    final pdfViewModel = ref.read(pdfViewerProvider.notifier);

    final globalEnvelope = ref.watch(globalEnvelopeProvider);
    final globalProgressMap = globalEnvelope.progressMap;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H3Medium(
              text: AppLocalizations.of(context)?.merge_documents ??
                  'Merge documents'),
          const SizedBox(height: 20),
          if (state.mergeDocuments.isNotEmpty) ...[
            SelectedDocumentsList(
              documents: state.mergeDocuments.map((e) => e.document).toList(),
              progressMap: globalProgressMap,
              onRemoveDocument: (document) {
                viewModel.clearMergeDocument();
              },
            ),
            const SizedBox(height: 20),
            AvailableDocumentsDropdown(
              labelText:
                  AppLocalizations.of(context)?.merge_with ?? "Merge with",
              documents: globalEnvelope.envelope.documents ?? [],
              initialIndex: pdfState.currentDocumentIndex,
              onDocumentSelected: (selectedDocument) {
                int index = globalEnvelope.envelope.documents
                        ?.indexOf(selectedDocument) ??
                    0;
                pdfViewModel.updateCurrentDocument(index);
              },
            ),
            const SizedBox(height: 24),
          ] else
            _buildEmptyUploadArea(viewModel, context, ref),
          SizedBox(
            width: double.maxFinite,
            child: SolidButtonWidget(
              isLoading: state.isLoading,
              label: AppLocalizations.of(context)?.merge ?? 'Merge',
              onPressed: () async {
                await viewModel.addMergeDocuments(context);
              },
              labelColor: AppColors.white,
              isEnabled: state.mergeDocuments.isNotEmpty,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyUploadArea(SigningDocumentPreviewPageViewmodel viewModel,
      BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        GestureDetector(
          onTap: () =>
              viewModel.pickMergeDocumentWithoutProcessing(context, ref),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: ShapeDecoration(
              shape: AppBorders.dashedBorder(
                dashWidth: 6.0,
                dashSpace: 6.0,
                strokeWidth: 1.0,
                color: AppColors.brandNeutral400,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppColors.accentPurple100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: SvgPicture.asset(
                      AppIcons.fileUploadIcon,
                      width: 32,
                      height: 32,
                      colorFilter: const ColorFilter.mode(
                        AppColors.brandPrimary600,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  H4Medium(
                    text: AppLocalizations.of(context)?.click_to_upload ??
                        'Click to upload',
                    color: AppColors.brandPrimary600,
                  ),
                  const SizedBox(height: 4),
                  B4Regular(
                    text: AppLocalizations.of(context)
                            ?.add_any_documents_that_you_want_to_merge_with_the_previously_uploaded_documents ??
                        'Add any documents that you want to merge with the previously uploaded documents',
                    color: AppColors.brandNeutral500,
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 104),
      ],
    );
  }
}
