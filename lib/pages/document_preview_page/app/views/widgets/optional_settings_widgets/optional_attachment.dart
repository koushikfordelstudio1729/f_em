// attachment.dart
import 'package:em_signer_flutter/commons/components/document_uploader/app/views/animated_progress_bar.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class OptionalAttachment extends ConsumerWidget {
  // final bool isTemplate;
  final List<EMDocumentEntity> attachments;
  final Function(BuildContext) pickAndProcessAttachments;
  final Map<String, double> progressMap;
  final Function(EMDocumentEntity) removeAttachment;

  const OptionalAttachment({
    super.key,
    // this.isTemplate = false,
    required this.attachments,
    required this.pickAndProcessAttachments,
    required this.progressMap,
    required this.removeAttachment,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    // final templateState = ref.watch(templatePageProvider);
    // final viewModel = ref.read(documentPreviewPageProvider.notifier);
    // final templateViewModel = ref.read(templatePageProvider.notifier);

    // Use attachments based on isTemplate
    // final attachments = isTemplate
    //     ? templateState.attachments
    //     : globalEnvelopeState.envelope.attachments;

    return Padding(
      padding: const EdgeInsets.all(0.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B3Medium(
              text: AppLocalizations.of(context)?.attachments ?? "Attachments"),
          const SizedBox(height: 6),
          if (attachments.isEmpty)
            GestureDetector(
              onTap: () {
                pickAndProcessAttachments(context);
                // if (isTemplate) {
                //   templateViewModel.pickAndProcessAttachments(context);
                // } else {
                //   viewModel.pickAndProcessAttachments(context);
                // }
              },
              child: _buildEmptyUploadArea(context, null, ref),
            )
          else
            GestureDetector(
              onTap: () {
                pickAndProcessAttachments(context);
                attachments.map((attachment) {
                  final currentProgress =
                      progressMap[attachment.documentId] ?? 0.0;
                  return _buildAttachmentDetails(
                      attachment, currentProgress, ref);
                }).toList();
              },
              child: _buildEmptyUploadArea(context, attachments, ref),
            ),
        ],
      ),
    );
  }

  Widget _buildAttachmentDetails(
      EMDocumentEntity attachment, double progress, WidgetRef ref) {
    // final templateViewModel = ref.read(templatePageProvider.notifier);
    // final viewModel = ref.read(documentPreviewPageProvider.notifier);

    final isUploading = attachment.status == 'uploading';
    print(
        'Building attachment ${attachment.documentId} with status ${attachment.status} and progress $progress');

    return Container(
      padding: const EdgeInsets.fromLTRB(10, 8, 14, 12),
      margin: const EdgeInsets.only(bottom: 12),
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
              AppColors.brandPrimary600,
              BlendMode.srcIn,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                B3Bold(text: attachment.title),
                if (isUploading) const SizedBox(height: 12),
                if (isUploading)
                  AnimatedProgressBar(
                    progress: progress,
                    key:
                        ValueKey('progress-${attachment.documentId}-$progress'),
                  ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              removeAttachment(attachment);
              // if (isTemplate) {
              //   templateViewModel.removeAttachment(attachment);
              // } else {
              //   viewModel.removeAttachment(attachment);
              // }
            },
            child: SvgPicture.asset(
              width: 20,
              height: 20,
              AppIcons.deleteIcon,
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

  Widget _buildEmptyUploadArea(BuildContext context,
      List<EMDocumentEntity>? listAttachments, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        shape: AppBorders.dashedBorder(
          dashWidth: 6.0,
          dashSpace: 6.0,
          strokeWidth: 1.0,
          color: AppColors.brandNeutral400,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 48,
            height: 48,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.brandPrimary50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SvgPicture.asset(
              AppIcons.fileUploadIcon,
              width: 32,
              height: 32,
              colorFilter: const ColorFilter.mode(
                AppColors.brandPrimary600,
                BlendMode.srcIn,
              ),
            ),
          ),
          const SizedBox(height: 12),
          H4Medium(
            text: AppLocalizations.of(context)?.click_to_upload ??
                'Click to upload',
            color: AppColors.brandPrimary600,
          ),
          const SizedBox(height: 4),
          B4Regular(
            text: AppLocalizations.of(context)?.upload_supporting_documents ??
                'Add any supporting documents that may be required by signatories/reviewers to refer',
            color: AppColors.brandNeutral500,
            textAlign: TextAlign.center,
          ),
          if (attachments != null) _buildListAttachments(attachments, ref)
        ],
      ),
    );
  }

  Widget _buildListAttachments(List<EMDocumentEntity> list, WidgetRef ref) {
    return ListView.builder(
      shrinkWrap: true,
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      itemCount: list.length,
      itemBuilder: (context, index) => _buildAttachmentDetails(
          list[index], progressMap[list[index].documentId] ?? 0.0, ref),
    );
  }

  Widget _buildDocumentListItem(EMDocumentEntity document) {
    return InkWell(
      onTap: () {},
    );
  }
}
