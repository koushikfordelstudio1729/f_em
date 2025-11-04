import 'package:em_signer_flutter/commons/components/document_uploader/app/views/animated_progress_bar.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SelectedDocumentListItem extends StatelessWidget {
  final EMDocumentEntity file;
  final double progress;
  final Function(EMDocumentEntity) onRemoveDocument;

  const SelectedDocumentListItem({
    super.key,
    required this.file,
    required this.progress,
    required this.onRemoveDocument,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.brandNeutral100,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(
            width: 20,
            height: 20,
            AppIcons.draftIcon,
            colorFilter: const ColorFilter.mode(
              Color.fromRGBO(0, 61, 208, 1),
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                B3Bold(text: file.title),
                if (file.status == 'uploading') const SizedBox(height: 12),
                if (file.status == 'uploading')
                  AnimatedProgressBar(
                    progress: progress,
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          file.status == 'uploading'
              ? GestureDetector(
                  onTap: () {
                    onRemoveDocument(file);
                  },
                  child: SvgPicture.asset(
                    AppIcons.closeIcon,
                    width: 16,
                    height: 16,
                    colorFilter: const ColorFilter.mode(
                      AppColors.brandNeutral700,
                      BlendMode.srcIn,
                    ),
                  ),
                )
              : GestureDetector(
                  onTap: () {
                    onRemoveDocument(file);
                  },
                  child: SvgPicture.asset(
                    AppIcons.deleteIcon,
                    width: 18,
                    height: 18,
                    colorFilter: const ColorFilter.mode(
                      AppColors.stateRed600,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
