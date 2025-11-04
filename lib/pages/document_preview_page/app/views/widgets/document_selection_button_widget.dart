import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/available_documents_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DocumentSelectionButtonWidget extends ConsumerWidget {
  const DocumentSelectionButtonWidget({
    super.key,
    required this.documents,
    this.buttonKey,
    this.hasWhiteBorder = false,
  });

  final List<EMDocumentEntity> documents;
  final GlobalKey? buttonKey;
  final bool hasWhiteBorder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(documentPreviewPageProvider);
    final pdfState = ref.watch(pdfViewerProvider);

    // final viewModel = ref.read(documentPreviewPageProvider.notifier);

    return Container(
      key: buttonKey ?? buttonKey,
      padding: const EdgeInsets.all(6),
      height: 40,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color:
              hasWhiteBorder ? AppColors.brandNeutral100 : Colors.transparent),
      child: GestureDetector(
        onTap: () {
          openCustomBottomSheet(
            context: context,
            child: AvailableDocumentsList(
              documents: documents,
            ),
          );
        },
        child: Row(
          children: [
            Expanded(
              child: B3Medium(
                text: documents.isNotEmpty
                    ? documents[pdfState.currentDocumentIndex].title
                    : AppLocalizations.of(context)?.document ?? 'Document',
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 12),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 2, horizontal: 6),
              decoration: BoxDecoration(
                color: AppColors.brandPrimary50,
                borderRadius: BorderRadius.circular(4),
              ),
              child: B4Medium(
                text:
                    '${pdfState.currentDocumentIndex + 1}/${documents.length}',
                color: AppColors.brandPrimary700,
              ),
            ),
            const SizedBox(width: 4),
            SvgPicture.asset(
              AppIcons.downArrowIcon,
              width: 20,
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
