// document_signing_attachments_toggle_widget.dart

import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/document_signing_attachment_widgets.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/attachment_file_entity.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../all_envelopes/app/providers/other_actions_provider.dart';

class DocumentSigningAttachmentsToggleWidget extends ConsumerWidget {
  final int? workflowId;
  const DocumentSigningAttachmentsToggleWidget({super.key, this.workflowId});

  Future<void> _handleFilePicking(BuildContext context, WidgetRef ref) async {
    try {
      final utils = Utils();
      final List<PlatformFile> pickedFiles =
          await utils.pickDocumentsFromDevice();
      final int documentIdsEntity = await ref
          .watch(otherActionsPageProvider.notifier)
          .getDocumentIds(
              context, workflowId.toString(), ref, 'Pending', '', '');

      if (pickedFiles.isNotEmpty) {
        // Create attachments
        final attachments = pickedFiles
            .map((file) =>
                AttachmentFileEntity.fromPlatformFile(file, documentIdsEntity))
            .toList();

        // Create base64 files list
        List<Map<String, String>> base64Files = [];

        // Convert each file to base64
        for (var attachment in attachments) {
          if (attachment.path != null) {
            final bytes = await File(attachment.path!).readAsBytes();
            final base64String = base64Encode(bytes);

            base64Files.add({
              'id': documentIdsEntity
                  .toString(), // Include the attachment ID for reference
              'name': attachment.name,
              'base64': base64String,
            });
          }
        }

        // Add attachments and base64Files to state (only once)
        final notifier = ref.read(documentSigningPageProvider.notifier);
        notifier.addAttachments(attachments);
        notifier.addBase64Files(base64Files);

        // Show attachments list if context is still valid
        if (context.mounted) {
          Navigator.pop(context);
          await showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) =>
                DocumentSigningAttachmentWidget(workflowId: workflowId!),
          );
        }
      }
    } catch (e) {
      print('Error picking documents: $e');
      // Optionally show an error message to the user
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                '${AppLocalizations.of(context)?.error_picking_documents ?? "Error picking documents"}: $e'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            AppImages.attachmentPicture,
            height: 140,
          ),
          const SizedBox(height: 16),
          H2Medium(
            text: AppLocalizations.of(context)?.no_attachments_added ??
                'No attachments added',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 8),
          B3Medium(
            text: AppLocalizations.of(context)
                    ?.upload_documents_which_you_want_to_add_as_attachments_with_this_envelope ??
                'Upload documents which you want to add as attachments with this envelope',
            textAlign: TextAlign.center,
            color: AppColors.brandNeutral600,
          ),
          const SizedBox(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
            child: SizedBox(
              width: double.maxFinite,
              child: SolidButtonWidget(
                label: AppLocalizations.of(context)?.add_attachments ??
                    'Add attachments',
                onPressed: () => _handleFilePicking(context, ref),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
