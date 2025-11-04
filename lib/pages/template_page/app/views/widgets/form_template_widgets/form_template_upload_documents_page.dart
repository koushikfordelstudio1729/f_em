import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/doc_upload_info_card.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/form_template_widgets/template_upload_and_scan_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FormTemplateUploadDocumentsPage extends ConsumerWidget {
  const FormTemplateUploadDocumentsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateState = ref.watch(templatePageProvider);
    final templateViewModel = ref.watch(templatePageProvider.notifier);
    final sampleDocuments = templateState.templateDetails;

    return Expanded(
      child: SingleChildScrollView(
        child: Padding(
          padding:
              const EdgeInsets.only(left: 16, right: 16, top: 24, bottom: 24),
          child: Column(
            children: [
              const DocUploadInfoCard(),
              const SizedBox(height: 24),
              ...List.generate(
                sampleDocuments.length,
                (index) => Column(
                  children: [
                    TemplateUploadAndScanWidget(
                      label: sampleDocuments[index].documentName,
                      documents: templateState.formTemplateFlowState.documents,
                      progressMap: templateState.progressMap,
                      onRemoveDocument: templateViewModel.removeDocument,
                      sectionIndex: index, // Pass the section index
                    ),
                    if (index != sampleDocuments.length - 1)
                      const SizedBox(height: 24),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
