import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/available_documents_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class AvailableDocumentsDropdown extends StatelessWidget {
  final String labelText;
  final List<EMDocumentEntity> documents;
  final int initialIndex;
  final ValueChanged<EMDocumentEntity> onDocumentSelected;

  const AvailableDocumentsDropdown({
    super.key,
    required this.labelText,
    required this.documents,
    required this.initialIndex,
    required this.onDocumentSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(text: labelText),
        const SizedBox(height: 8),
        TextFormField(
          controller: TextEditingController(
            text: documents.isNotEmpty
                ? documents[initialIndex].title
                : AppLocalizations.of(context)?.select_document ?? 'Select document',
          ),
          readOnly: true,
          onTap: () {
            openCustomBottomSheet(
              context: context,
              child: AvailableDocumentsList(
                documents: documents,
              ),
            );
          },
          style: TextStyles.b3Medium(),
          decoration: InputDecoration(
            isCollapsed: true,
            contentPadding: const EdgeInsetsDirectional.symmetric(
              vertical: 12.0,
              horizontal: 16.0,
            ),
            hintStyle: TextStyles.b3Medium(
              color: AppColors.brandNeutral400,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandNeutral200,
                width: 1.0,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandNeutral200,
                width: 1.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.brandPrimary600,
                width: 1.0,
              ),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.0),
              borderSide: const BorderSide(
                color: AppColors.stateRed400,
                width: 1.0,
              ),
            ),
            suffixIcon: Padding(
              padding: const EdgeInsetsDirectional.only(end: 16.0),
              child: SizedBox(
                width: 18.0,
                height: 18.0,
                child: SvgPicture.asset(
                  AppIcons.downArrowIcon,
                  height: 18.0,
                  width: 18.0,
                ),
              ),
            ),
            suffixIconConstraints: const BoxConstraints(
              maxHeight: 18.0,
              maxWidth: 34.0,
            ),
          ),
        ),
      ],
    );
  }
}
