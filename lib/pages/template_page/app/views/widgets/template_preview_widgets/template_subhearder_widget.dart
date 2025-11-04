import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/template_available_documents.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/template_preview_participants_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TemplateSubhearderWidget extends ConsumerWidget {
  final bool isEditIcon;

  const TemplateSubhearderWidget({
    super.key,
    this.isEditIcon = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final templateState = ref.watch(templatePageProvider);
    final pdfState = ref.watch(pdfViewerProvider);
    final pdfVm = ref.read(pdfViewerProvider.notifier);
    
    if (templateState.templateDetails.isEmpty) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            B3Medium(
              text: AppLocalizations.of(context)?.no_documents_available ??
                  "No documents available",
              color: AppColors.brandNeutral900,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        openCustomBottomSheet(
          context: context,
          child: TemplateAvailableDocuments(
            documents: templateState.templateDetails,
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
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
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            B3Medium(
              text: templateState
                      .templateDetails[pdfState.currentDocumentIndex]
                      .documentName ??
                  "",
              color: AppColors.brandNeutral900,
              overflow: TextOverflow.ellipsis,
            ),
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.brandPrimary50,
                    borderRadius: BorderRadius.circular(4.0),
                  ),
                  child: B4Medium(
                      text:
                          "${pdfState.currentDocumentIndex + 1}/${templateState.templateDetails.length}",
                      color: AppColors.brandPrimary700),
                ),
                const SizedBox(width: 4),
                SvgPicture.asset(AppIcons.downArrowIcon, height: 20, width: 20),
                if (templateState.selectedParticipants.isNotEmpty &&
                    templateState.selectedParticipants.length ==
                        templateState.signatoryCount) ...[
                  const SizedBox(width: 12),
                  Container(
                    height: 21,
                    decoration: const BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: AppColors.brandNeutral300,
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  InkWell(
                    onTap: () {
                      openCustomBottomSheet(
                          context: context,
                          child: const TemplatePreviewParticipantsWidget());
                    },
                    child: Row(
                      children: [
                        SvgPicture.asset(AppIcons.groupIcon,
                            height: 20, width: 20),
                        const SizedBox(width: 4),
                        SvgPicture.asset(
                          AppIcons.downArrowIcon,
                          height: 20,
                          width: 20,
                          color: AppColors.brandNeutral600,
                        ),
                      ],
                    ),
                  )
                ]
              ],
            ),
          ],
        ),
      ),
    );
  }
}
