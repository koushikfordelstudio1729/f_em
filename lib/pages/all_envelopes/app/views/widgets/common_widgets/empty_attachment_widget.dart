import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/other_actions_viewmodel.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import '../../../../../../commons/constants/app_images.dart';

class EmptyAttachmentWidget extends ConsumerStatefulWidget {
  final String workflowId;
  const EmptyAttachmentWidget({super.key, required this.workflowId});

  _EmptyAttachmentWidgetState createState() => _EmptyAttachmentWidgetState();
}

class _EmptyAttachmentWidgetState extends ConsumerState<EmptyAttachmentWidget> {
  File? _selectedFile;
  String? _fileContent;
  String? _encodedString;
  String? fileName;
  @override
  void dispose() {
    super.dispose();
  }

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
      viewModel.getDocumentIds(
          context,
          widget.workflowId,
          ref,
          AppLocalizations.of(context)?.attachments ?? 'Attachments',
          _encodedString!,
          fileName!);
    }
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
      child: Padding(
        padding:
            const EdgeInsetsDirectional.symmetric(vertical: 42, horizontal: 16),
        child: Column(
          children: [
            Center(
              child: Image.asset(
                AppImages.recallCommonEnvelope,
                fit: BoxFit.cover,
                width: 107,
                height: 124,
              ),
            ),
            Center(
              child: H2Medium(
                text: AppLocalizations.of(context)?.no_attachments_added ??
                    'No Attachments added',
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            SizedBox(
              width: double.infinity,
              child: SolidButtonWidget(
                  label: AppLocalizations.of(context)?.add_attachments ??
                      'Add attachment',
                  onPressed: () {
                    pickFileAndConvertToBase64(viewModel);
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
