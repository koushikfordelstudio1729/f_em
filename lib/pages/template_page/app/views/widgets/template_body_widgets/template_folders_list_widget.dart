import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/template_page/app/views/widgets/template_body_widgets/template_folder_card.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_folder_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TemplateFoldersListWidget extends StatelessWidget {
  final List<TemplateFolderEntity> folders;
  final bool showHeader;
  final int? linkworklfowId;

  const TemplateFoldersListWidget({
    super.key,
    required this.folders,
    this.showHeader = true,
    this.linkworklfowId,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
          top: 16.0, left: 16.0, right: 16.0, bottom: 0.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (showHeader)
            Text(
              AppLocalizations.of(context)?.template_folders ??
                  'Template folders',
              style: const TextStyle(
                fontFamily: 'DM Sans',
                fontSize: 12.0,
                fontWeight: FontWeight.normal,
                color: AppColors.brandNeutral500,
              ),
            ),
          if (showHeader) const SizedBox(height: 8.0),
          Column(
            children: List.generate(folders.length, (index) {
              final folder = folders[index];
              return Column(
                children: [
                  TemplateFolderCard(folder: folder),
                  if (index != folders.length - 1) const SizedBox(height: 8.0),
                ],
              );
            }),
          ),
        ],
      ),
    );
  }
}
