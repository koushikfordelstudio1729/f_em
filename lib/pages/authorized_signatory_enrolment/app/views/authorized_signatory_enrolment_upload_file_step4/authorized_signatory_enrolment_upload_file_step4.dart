import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list_item.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/components/upload_file/app/views/upload_file_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_upload_file_step4/authorized_signatory_enrolment_upload_file_step4_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthorizedSignatoryEnrolmentUploadFileStep4 extends ConsumerWidget {
  const AuthorizedSignatoryEnrolmentUploadFileStep4({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state =
        ref.watch(authorizedSignatoryEnrolmentUploadFileStep4Provider);
    final viewModel =
        ref.read(authorizedSignatoryEnrolmentUploadFileStep4Provider.notifier);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B1Medium(text: "Organisation/ Signatory documents"),
          const SizedBox(height: 20),
          Row(
            children: [
              B3Medium(
                  text: 'Upload authorised signatory photo*',
                  color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          if (state.signatoryPhoto == null &&
              !state.isUploadingSignatoryPhoto) ...[
            UploadFileWidget(
              title: 'Upload',
              subTitle: '  Allowed file types are JPG & PNG',
              onTap: () => viewModel.uploadSignatoryPhoto(context, ref),
              borderColor: AppColors.brandNeutral400,
            ),
          ] else if (state.isUploadingSignatoryPhoto ||
              state.signatoryPhoto != null) ...[
            SelectedDocumentListItem(
              file: state.signatoryPhoto ??
                  EMDocumentEntity(
                    documentId: "uploading",
                    title: "Uploading...",
                    status: "uploading",
                    createdDate: DateTime.now(),
                    fileData: "",
                    sectionIndex: 0,
                  ),
              progress: state.progressMap['signatory_photo'] ?? 0.0,
              onRemoveDocument: (value) => viewModel.removeSignatoryPhoto(ref),
            ),
          ],
          const SizedBox(height: 20),
          TextfieldDropdown(
            label: "Authorised signatory proof*",
            hintText: "Select document type",
            selectedItem: state.signatoryProofType,
            items: const [
              'Proof of address',
              'Proof of identity',
              'Proof of registration',
            ],
            getDisplayText: (item) => item,
            onItemSelected: (selected) {
              viewModel.updateSignatoryProofType(selected, ref);
            },
          ),
          const SizedBox(height: 8),
          if (state.signatoryProof == null &&
              !state.isUploadingSignatoryProof) ...[
            UploadFileWidget(
              title: 'Upload',
              subTitle: '  Allowed file types are JPG, JPEG, PDF & PNG',
              onTap: () => viewModel.uploadSignatoryProof(context, ref),
              borderColor: AppColors.brandNeutral400,
            ),
          ] else if (state.isUploadingSignatoryProof ||
              state.signatoryProof != null) ...[
            SelectedDocumentListItem(
              file: state.signatoryProof ??
                  EMDocumentEntity(
                    documentId: "uploading",
                    title: "Uploading...",
                    status: "uploading",
                    createdDate: DateTime.now(),
                    fileData: "",
                    sectionIndex: 0,
                  ),
              progress: state.progressMap['signatory_proof'] ?? 0.0,
              onRemoveDocument: (value) => viewModel.removeSignatoryProof(ref),
            ),
          ],
          const SizedBox(height: 20),
          TextfieldDropdown(
            label: "ID proof of the authorised signatory*",
            hintText: "Select document type",
            selectedItem: state.idProofType,
            items: const [
              'Proof of address',
              'Proof of identity',
              'Proof of registration',
            ],
            getDisplayText: (item) => item,
            onItemSelected: (selected) {
              viewModel.updateIdProofType(selected, ref);
            },
          ),
          const SizedBox(height: 8),
          if (state.idProof == null && !state.isUploadingIdProof) ...[
            UploadFileWidget(
              title: 'Upload',
              subTitle: '  Allowed file types are JPG, JPEG, PDF & PNG',
              onTap: () => viewModel.uploadIdProof(context, ref),
              borderColor: AppColors.brandNeutral400,
            ),
          ] else if (state.isUploadingIdProof || state.idProof != null) ...[
            SelectedDocumentListItem(
              file: state.idProof ??
                  EMDocumentEntity(
                    documentId: "uploading",
                    title: "Uploading...",
                    status: "uploading",
                    createdDate: DateTime.now(),
                    fileData: "",
                    sectionIndex: 0,
                  ),
              progress: state.progressMap['id_proof'] ?? 0.0,
              onRemoveDocument: (value) => viewModel.removeIdProof(ref),
            ),
          ],
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: ShapeDecoration(
              color: const Color(0xFFFFF6F1),
              shape: DashedBorder(
                color: const Color(0xFFFDAB7A),
                dashWidth: 5,
                dashSpace: 6,
                strokeWidth: 1,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: B4Medium(
                    text:
                        'Please make sure that any uploaded document is fully readable, and the consolidated size of above uploaded files, should not exceed the maximum size of 10MB.',
                    color: AppColors.brandNeutral900,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
