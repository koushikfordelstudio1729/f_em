import 'dart:ui';

import 'package:em_signer_flutter/commons/components/pdf_viewer/app/views/pdf_viewer_from_base64_new.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_template_details_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DocumentViewModalWidget extends StatelessWidget {
  final FlexiFormTemplateDetailsEntity templateDetailsEntity;

  const DocumentViewModalWidget({
    super.key,
    required this.templateDetailsEntity,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
          child: Container(color: const Color(0xff1c1c1e).withOpacity(0.6)),
        ),
        Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            height: MediaQuery.of(context).size.height * 0.8,
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: SvgPicture.asset(AppIcons.closeIcon,
                            width: 20, height: 20),
                      ),
                    ),
                  ],
                ),
                // Content Area
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        // Title Row
                        Container(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: H3Medium(
                                  text:
                                      templateDetailsEntity.documentName ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  color: AppColors.brandNeutral800,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // Implement download functionality here
                                },
                                child: SvgPicture.asset(
                                  AppIcons.downloadIcon,
                                  width: 20,
                                  height: 20,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.brandPrimary600,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Scrollable Content
                        Expanded(
                          child: templateDetailsEntity.base64FileData != null
                              ? PdfViewerFromBase64New(
                                  base64Strings: [
                                    templateDetailsEntity.base64FileData!
                                  ],
                                  scrollEnabled: ValueNotifier(true),
                                )
                              : Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: AppColors.brandNeutral50,
                                  ),
                                  margin: const EdgeInsets.all(16),
                                  child: Center(
                                    child: B3Regular(
                                      text: AppLocalizations.of(context)
                                              ?.no_document_found ??
                                          'No document found',
                                      color: AppColors.brandNeutral800,
                                    ),
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
