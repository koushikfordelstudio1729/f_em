import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/attachment_file_entity.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class DocumentSigningAttachmentWidget extends ConsumerWidget {
  final int? workflowId;
  const DocumentSigningAttachmentWidget({super.key, this.workflowId});

  Future<void> _handleFilePicking(BuildContext context, WidgetRef ref) async {
    try {
      final utils = Utils();

      final List<PlatformFile> pickedFiles =
          await utils.pickDocumentsFromDevice();

      if (pickedFiles.isNotEmpty) {
        // Get current attachments from state
        final currentAttachments =
            ref.read(documentSigningPageProvider).attachments;

        // Check for duplicates
        final duplicateFiles = pickedFiles.where((pickedFile) {
          return currentAttachments
              .any((existing) => existing.name == pickedFile.name);
        }).toList();

        if (duplicateFiles.isNotEmpty) {
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                    ' ${AppLocalizations.of(context)?.file ?? "File"}${duplicateFiles.length > 1 ? (AppLocalizations.of(context)?.s ?? 's') : ''} ${duplicateFiles.map((f) => f.name).join(", ")} ${AppLocalizations.of(context)?.already_exist ?? "already exist"} ${duplicateFiles.length > 1 ? '' : 's'}'),
              ),
            );
          }
          return;
        }
        // Create attachments for non-duplicate files
        final attachments = pickedFiles
            .map((file) =>
                AttachmentFileEntity.fromPlatformFile(file, workflowId!))
            .toList();

        // Create base64 files list
        List<Map<String, String>> base64Files = [];

        // Convert each file to base64
        for (var attachment in attachments) {
          if (attachment.path != null) {
            final bytes = await File(attachment.path!).readAsBytes();
            final base64String = base64Encode(bytes);

            base64Files.add({
              'id': attachment.id,
              'name': attachment.name,
              'base64': base64String,
            });
          }
        }

        // Add attachments and base64Files to state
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
                DocumentSigningAttachmentWidget(workflowId: workflowId),
          );
        }
      }
    } catch (e) {
      print('Error picking documents: $e');
      if (context.mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error picking documents: $e'),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final attachments = ref.watch(documentSigningPageProvider).attachments;

    if (attachments.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        }
      });
    }

    return Container(
      height: MediaQuery.of(context).size.height * 0.4,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                H3Medium(
                  text: 'Attachments',
                  color: AppColors.brandNeutral900,
                ),
                GestureDetector(
                  onTap: () => _handleFilePicking(context, ref),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppIcons.addIcon,
                        height: 16,
                        width: 16,
                        colorFilter: const ColorFilter.mode(
                          AppColors.brandPrimary600,
                          BlendMode.srcIn,
                        ),
                      ),
                      const SizedBox(width: 4),
                      B3Medium(
                        text: 'Add',
                        color: AppColors.brandPrimary600,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    ...attachments.map((attachment) => Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 16,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.brandNeutral100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                AppIcons.attachmentDocumentIcon,
                                height: 20,
                                width: 20,
                                colorFilter: const ColorFilter.mode(
                                  AppColors.brandPrimary600,
                                  BlendMode.srcIn,
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: B3Bold(
                                  text: attachment.name,
                                  color: AppColors.brandNeutral900,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  ref
                                      .read(
                                          documentSigningPageProvider.notifier)
                                      .removeAttachment(attachment.id);
                                },
                                child: SvgPicture.asset(
                                  AppIcons.deleteIcon,
                                  height: 20,
                                  width: 20,
                                  colorFilter: const ColorFilter.mode(
                                    AppColors.stateRed600,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            child: Column(
              mainAxisSize:
                  MainAxisSize.min, // Prevents over-expansion of space
              children: [
                const SizedBox(height: 16), // Fixed spacing above the button
                SizedBox(
                  width: double.infinity,
                  child: SolidButtonWidget(
                    label: 'Done',
                    labelColor: AppColors.white,
                    onPressed: () async {
                      await ref
                          .read(documentSigningPageProvider.notifier)
                          .handleAddAttachment(context);
                      ref
                          .read(documentSigningPageProvider.notifier)
                          .clearAttachments();
                    },
                  ),
                ),
                const SizedBox(height: 5), // Fixed spacing below the button
              ],
            ),
          )
        ],
      ),
    );
  }
}
