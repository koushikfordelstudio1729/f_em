import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/upload_file/app/views/upload_file_widget.dart';
import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list_item.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/commons/components/legal_disclaimer_action_dialog/legal_disclaimer_action_dialog.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'dsc_foreign_applicant_upload_step2_provider.dart';

class DscForeignApplicantUploadStep2View extends ConsumerWidget {
  const DscForeignApplicantUploadStep2View({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dscForeignApplicantUploadStep2Provider);
    final viewModel = ref.read(dscForeignApplicantUploadStep2Provider.notifier);

    Widget buildUploadSection({
      required String documentType,
      required EMDocumentEntity? document,
      required bool isUploading,
      required VoidCallback onTapUpload,
      required VoidCallback onRemove,
      required String subTitle,
    }) {
      if (document == null && !isUploading) {
        return UploadFileWidget(
          title: 'Upload',
          subTitle: subTitle,
          onTap: onTapUpload,
          borderColor: AppColors.brandNeutral400,
        );
      } else {
        return SelectedDocumentListItem(
          file: document ??
              EMDocumentEntity(
                documentId: "uploading",
                title: "Uploading...",
                status: "uploading",
                createdDate: DateTime.now(),
                fileData: "",
                sectionIndex: 0,
              ),
          progress: state.progressMap[documentType] ?? 0.0,
          onRemoveDocument: (_) => onRemove(),
        );
      }
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    _buildSectionTitle('Applicant photo*'),
                    const SizedBox(height: 8),
                    buildUploadSection(
                      documentType: 'applicant_photo',
                      document: state.applicantPhoto,
                      isUploading: state.isUploadingApplicantPhoto,
                      onTapUpload: () =>
                          viewModel.uploadApplicantPhoto(context, ref),
                      onRemove: () => ref
                          .read(dscForeignApplicantUploadStep2Provider.notifier)
                          .state = state.copyWith(clearApplicantPhoto: true),
                      subTitle: '  Allowed file types are JPG & PNG',
                    ),
                    const SizedBox(height: 20),
                    TextfieldDropdown<String>(
                      label: "ID proof",
                      hintText: "Select document type",
                      selectedItem: state.idProofType,
                      items: const [
                        'Proof of address',
                        'Proof of identity',
                        'Proof of registration'
                      ],
                      getDisplayText: (item) => item ?? '',
                      onItemSelected: viewModel.selectIdProof,
                    ),
                    const SizedBox(height: 8),
                    buildUploadSection(
                      documentType: 'id_proof',
                      document: state.idProof,
                      isUploading: state.isUploadingIdProof,
                      onTapUpload: () => viewModel.uploadIdProof(context, ref),
                      onRemove: () => ref
                          .read(dscForeignApplicantUploadStep2Provider.notifier)
                          .state = state.copyWith(clearIdProof: true),
                      subTitle: '  Allowed file types are JPG, JPEG, PDF & PNG',
                    ),
                    const SizedBox(height: 20),
                    TextfieldDropdown<String>(
                      label: "Address proof",
                      hintText: "Select document type",
                      selectedItem: state.addressProofType,
                      items: const [
                        'Proof of address',
                        'Proof of identity',
                        'Proof of registration'
                      ],
                      getDisplayText: (item) => item ?? '',
                      onItemSelected: viewModel.selectAddressProof,
                    ),
                    const SizedBox(height: 8),
                    buildUploadSection(
                      documentType: 'address_proof',
                      document: state.addressProof,
                      isUploading: state.isUploadingAddressProof,
                      onTapUpload: () =>
                          viewModel.uploadAddressProof(context, ref),
                      onRemove: () => ref
                          .read(dscForeignApplicantUploadStep2Provider.notifier)
                          .state = state.copyWith(clearAddressProof: true),
                      subTitle: '  Allowed file types are JPG, JPEG, PDF & PNG',
                    ),
                    const SizedBox(height: 20),
                    _buildDashedInfoBox(),
                  ],
                ),
              ),
            ),
            LegalDisclaimerActionDialog(
              onProceed: viewModel.onSubmit,
              isLoading: state.isSubmitting,
              isProceedEnabled: viewModel.isFormValid,
              disclaimerText:
                  'Section 71 of IT Act stipulates that if anyone makes a misrepresentation or suppresses any material fact from the CCA or CA for obtaining any DSC such person shall be punishable with imprisonment up to 2 years or with fine up to one lakh rupees or with both.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String text) {
    return Row(
      children: [
        B3Medium(text: text, color: AppColors.brandNeutral900),
        const SizedBox(width: 6),
        SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
      ],
    );
  }

  Widget _buildDashedInfoBox() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: const Color(0xFFFFF6F1),
        shape: DashedBorder(
          color: const Color(0xFFFDAB7A),
          dashWidth: 5,
          dashSpace: 6,
          strokeWidth: 1,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
      child: B4Medium(
        text:
            'Please make sure that any uploaded document is fully readable, and the consolidated size of above uploaded files, should not exceed the maximum size of 10MB.',
        color: AppColors.brandNeutral600,
      ),
    );
  }
}
