import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/normal_document_viewer_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/normal_draft_viewer_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/base64_viewer_screen.dart';

import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/attachment_entity.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../viewmodels/other_actions_viewmodel.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class ShowAttachmentWidget extends ConsumerStatefulWidget {
  List<IndividualAttachmentEntity> attachments;
  final String workflowId;

  ShowAttachmentWidget({required this.attachments, required this.workflowId});

  _ShowAttachmentWidgetState createState() => _ShowAttachmentWidgetState();
}

class _ShowAttachmentWidgetState extends ConsumerState<ShowAttachmentWidget> {
  String? _encodedString;
  String? fileName;

  Future<void> pickFileAndConvertToBase64(
      OtherActionsViewmodel viewModel) async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result != null && result.files.single.path != null) {
      File file = File(result.files.single.path!);
      fileName = result.files.single.name;
      List<int> fileBytes = await file.readAsBytes();

      String encodedBase64 = base64Encode(fileBytes);
      setState(() {
        _encodedString = encodedBase64;
      });
      viewModel.getDocumentIds(context, widget.workflowId, ref, AppLocalizations.of(context)!.attachments ?? 'Attachments',
          _encodedString!, fileName!);
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = ref.read(otherActionsPageProvider.notifier);
    final state = ref.watch(otherActionsPageProvider);
    if (state.isLoading) {
      return const Center(
        child: BackdropLoader(),
      );
    }

    return Container(
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsetsDirectional.symmetric(
              vertical: 30, horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              H3Medium(
                text: AppLocalizations.of(context)!.attachments ??'Attachments',
              ),
              const SizedBox(
                height: 8,
              ),
              ...widget.attachments.map((item) {
                return Card(
                  elevation: 4, // Adds shadow to the card
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4), // Rounded corners
                  ),
                  color: AppColors.brandNeutral100,
                  child: ListTile(
                    leading: SvgPicture.asset(AppIcons.documentIcon),
                    title: B3Medium(text: item.attachmentName!),
                    trailing: GestureDetector(
                      onTap: () {
                        viewModel.deleteAttachment(
                            item.documentId!, context, ref);
                      },
                      child: SvgPicture.asset(
                        AppIcons.deleteIcon,
                        color: AppColors.stateRed600,
                      ),
                    ),
                    onTap: () {
                      if (item.attachmentName!.endsWith('.pdf')) {
                        // Handle tap action
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => NormalDraftViewerWidget(
                                  headerName: item.attachmentName!,
                                  item: null,
                                  status: 'Attachment',
                                  draftsResponse: null,
                                  attachment: item,
                                )));
                      } else {
                        Navigator.of(context).pushReplacement(MaterialPageRoute(
                            builder: (context) => Base64ViewerScreen(
                                  title: item.attachmentName!,
                                  base64Content: item.base64FileData!,
                                )));
                      }
                    },
                  ),
                );
              }).toList(),
              const SizedBox(
                height: 30,
              ),
              SizedBox(
                width: double.infinity,
                child: SolidButtonWidget(
                    label: AppLocalizations.of(context)!.add_attachments ?? 'Add attachment',
                    onPressed: () {
                      pickFileAndConvertToBase64(viewModel);
                    }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
