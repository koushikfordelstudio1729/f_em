import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class AvailableDocumentsList extends ConsumerWidget {
  final List<EMDocumentEntity> documents;
  // final ValueChanged<int>
  //     onDocumentSelected; // Callback to notify parent of selection

  const AvailableDocumentsList({
    super.key,
    required this.documents,
    // required this.onDocumentSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final state = ref.watch(documentPreviewPageProvider);
    // final viewModel = ref.read(documentPreviewPageProvider.notifier);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Column(
        children: List.generate(documents.length * 2 - 1, (index) {
          if (index.isEven) {
            final documentIndex = index ~/ 2;
            return _buildDocumentListItem(
                context, documents[documentIndex], documentIndex, ref);
          } else {
            return const SizedBox(height: 12);
          }
        }),
      ),
    );
  }

  _buildDocumentListItem(BuildContext context, EMDocumentEntity document,
      int documentIndex, WidgetRef ref) {
    return GestureDetector(
      onTap: () {
        ref
            .read(pdfViewerProvider.notifier)
            .updateCurrentDocument(documentIndex);
        Navigator.pop(context);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            SvgPicture.asset(
              AppIcons.draftIcon,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                Color.fromRGBO(0, 61, 208, 1),
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: H4Medium(
                text: document.title,
                color: ref.watch(pdfViewerProvider).currentDocumentIndex ==
                        documentIndex
                    ? AppColors.brandPrimary600
                    : AppColors.brandNeutral900,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (ref.watch(pdfViewerProvider).currentDocumentIndex ==
                documentIndex)
              SvgPicture.asset(
                AppIcons.checkIcon,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandPrimary600,
                  BlendMode.srcIn,
                ),
                width: 20,
                height: 20,
              ),
          ],
        ),
      ),
    );
  }
}
