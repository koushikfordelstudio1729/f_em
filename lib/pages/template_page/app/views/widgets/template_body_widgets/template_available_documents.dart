import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_template_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class TemplateAvailableDocuments extends ConsumerWidget {
  final List<FlexiFormTemplateDetailsEntity> documents;

  const TemplateAvailableDocuments({
    super.key,
    required this.documents,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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

  _buildDocumentListItem(
      BuildContext context,
      FlexiFormTemplateDetailsEntity document,
      int documentIndex,
      WidgetRef ref) {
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
            H4Medium(
              text: document.documentName ?? "",
              color: AppColors.brandNeutral900,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
