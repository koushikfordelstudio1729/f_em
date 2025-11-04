import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/upload_documents_widgets/document_upload_card.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/upload_documents_widgets/document_upload_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class UploadDocumentsPage extends ConsumerWidget {
  const UploadDocumentsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final viewModel = ref.watch(docInitiationPageProvider.notifier);

    final bool isDocumentLimitReached =
        (globalEnvelopeState.envelope.documents?.length ?? 0) >= 10;

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Expanded(
                  child: DocumentUploadCard(
                    title: AppLocalizations.of(context)?.scan_document ??
                        'Scan document',
                    iconPath: AppIcons.barcodeScanIcon,
                    onTap: isDocumentLimitReached
                        ? null
                        : () {
                            // Call the new scan document method
                            viewModel.scanAndProcessDocument(context);
                          },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DocumentUploadCard(
                    title: AppLocalizations.of(context)?.upload_document ??
                        'Upload document',
                    description: 'PDF, JPG, JPEG, PNG',
                    iconPath: AppIcons.uploadDocumentIcon,
                    onTap: isDocumentLimitReached
                        ? null
                        : () {
                            openCustomBottomSheet(
                              context: context,
                              child: DocumentUploadOptions(
                                parentContext: context,
                              ),
                            );
                          },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                child: SelectedDocumentsList(
                  documents: globalEnvelopeState.envelope.documents ?? [],
                  progressMap: globalEnvelopeState.progressMap,
                  onRemoveDocument: (file) {
                    viewModel.removeDocument(file);
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
