import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class DocUploadInfoCard extends StatelessWidget {
  const DocUploadInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F2EB), // Light peach background
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppIcons.infoIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandSecondary600,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                // Replace SizedBox with Expanded
                child: B3Medium(
                  text:
                      AppLocalizations.of(context)?.upload_the_correct_document_that_matches_the_template ?? 'Upload the correct document that matches the template.',
                  softWrap: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const SizedBox(width: 30),
              B4Regular(
                text: AppLocalizations.of(context)?.files_type_supported_pdf_doc_docx_xls_xlsx ?? 'Files type supported: PDF, DOC, DOCX, XLS, XLSX',
                color: AppColors.brandNeutral800,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
