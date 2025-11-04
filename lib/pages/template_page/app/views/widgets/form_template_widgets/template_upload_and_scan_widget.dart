import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list_item.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TemplateUploadAndScanWidget extends ConsumerWidget {
  final String? label;
  final List<EMDocumentEntity> documents;
  final Map<String, double> progressMap;
  final Function(EMDocumentEntity) onRemoveDocument;
  final int sectionIndex; // Add section index

  const TemplateUploadAndScanWidget({
    super.key,
    this.label,
    required this.documents,
    required this.progressMap,
    required this.onRemoveDocument,
    required this.sectionIndex, // Make it required
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Filter documents for this specific section
    final sectionDocuments =
        documents.where((doc) => doc.sectionIndex == sectionIndex).toList();
    final templateViewmodel = ref.watch(templatePageProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        B3Medium(
          text: label!,
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 8),
        ...sectionDocuments.map((document) => Column(
              children: [
                SelectedDocumentListItem(
                  file: document,
                  progress: progressMap[document.documentId] ?? 0.0,
                  onRemoveDocument: onRemoveDocument,
                ),
                const SizedBox(height: 12),
              ],
            )),
        if (sectionDocuments.isEmpty)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            decoration: ShapeDecoration(
              shape: AppBorders.dashedBorder(
                dashWidth: 6.0,
                dashSpace: 6.0,
                strokeWidth: 1.0,
                color: AppColors.brandNeutral400,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      templateViewmodel.pickAndProcessDocuments(
                        context,
                        sectionIndex:
                            sectionIndex, // Pass section index for form serial
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppIcons.fileUploadIcon,
                          width: 16,
                          height: 16,
                          colorFilter: const ColorFilter.mode(
                            AppColors.brandPrimary600,
                            BlendMode.srcIn,
                          ),
                        ),
                        const SizedBox(width: 4),
                        H4Medium(
                            text: AppLocalizations.of(context)?.upload ??
                                'Upload',
                            color: AppColors.brandPrimary600),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
      ],
    );
  }
}
