// applicant_enrolment_upload_step2.dart
import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list_item.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/components/upload_file/app/views/upload_file_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_upload_step2/applicant_enrollment_step2_di.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/applicant_enrolment_footer_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ApplicantEnrolmentUploadStep2 extends ConsumerWidget {
  final VoidCallback? onCancel;
  final VoidCallback? onProceed;

  const ApplicantEnrolmentUploadStep2({
    super.key,
    this.onCancel,
    this.onProceed,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(applicantEnrolmentStep2Provider);
    final viewModel = ref.read(applicantEnrolmentStep2Provider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    B1Medium(text: "Applicant documents"),
                    const SizedBox(height: 20),

                    // Warning Message at the top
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
                    const SizedBox(height: 20),

                    // Applicant Photo Section
                    Row(
                      children: [
                        B3Medium(
                          text: 'Applicant photo*',
                          color: AppColors.brandNeutral900,
                        ),
                        const SizedBox(width: 6),
                        SvgPicture.asset(AppIcons.infoIcon,
                            width: 16, height: 16),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (state.applicantPhotoPath == null &&
                        !state.isUploadingPhoto) ...[
                      UploadFileWidget(
                        title: 'Upload',
                        subTitle: '  Allowed file types are JPG & PNG',
                        onTap: () =>
                            viewModel.uploadApplicantPhoto(context, ref),
                        borderColor: AppColors.brandNeutral400,
                      ),
                    ] else if (state.isUploadingPhoto ||
                        state.applicantPhotoPath != null) ...[
                      SelectedDocumentListItem(
                        file: state.applicantPhotoDocument ??
                            EMDocumentEntity(
                              documentId: "uploading",
                              title: state.applicantPhotoPath != null
                                  ? "applicant_photo.jpg"
                                  : "Uploading...",
                              status: state.applicantPhotoPath != null
                                  ? "uploaded"
                                  : "uploading",
                              createdDate: DateTime.now(),
                              fileData: "",
                              sectionIndex: 0,
                            ),
                        progress: state.progressMap['applicant_photo'] ?? 0.0,
                        onRemoveDocument: (value) =>
                            viewModel.removeApplicantPhoto(),
                      ),
                    ],
                    const SizedBox(height: 20),

                    // PAN Proof Section
                    Row(
                      children: [
                        B3Medium(
                          text: 'Applicant PAN proof*',
                          color: AppColors.brandNeutral900,
                        ),
                        const SizedBox(width: 6),
                        SvgPicture.asset(AppIcons.infoIcon,
                            width: 16, height: 16),
                      ],
                    ),
                    const SizedBox(height: 8),
                    if (state.panProofPath == null &&
                        !state.isUploadingPanProof) ...[
                      UploadFileWidget(
                        title: 'Upload',
                        subTitle:
                            '  Allowed file types are JPG, JPEG, PDF & PNG',
                        onTap: () => viewModel.uploadPanProof(context, ref),
                        borderColor: AppColors.brandNeutral400,
                      ),
                    ] else if (state.isUploadingPanProof ||
                        state.panProofPath != null) ...[
                      SelectedDocumentListItem(
                        file: state.panProofDocument ??
                            EMDocumentEntity(
                              documentId: "uploading",
                              title: state.panProofPath != null
                                  ? "pan_proof.pdf"
                                  : "Uploading...",
                              status: state.panProofPath != null
                                  ? "uploaded"
                                  : "uploading",
                              createdDate: DateTime.now(),
                              fileData: "",
                              sectionIndex: 0,
                            ),
                        progress: state.progressMap['pan_proof'] ?? 0.0,
                        onRemoveDocument: (value) => viewModel.removePanProof(),
                      ),
                    ],
                    const SizedBox(height: 20),

                    // ID Proof Type Dropdown
                    TextfieldDropdown(
                      label: "Organisation ID card of applicant*",
                      hintText: "Select document type",
                      selectedItem: state.idProofType,
                      items: const [
                        'Proof of address',
                        'Proof of identity',
                        'Proof of registration',
                      ],
                      getDisplayText: (item) => item ?? '',
                      onItemSelected: (selected) {
                        viewModel.setIdProofType(selected);
                      },
                    ),
                    const SizedBox(height: 8),

                    // ID Proof Upload
                    if (state.idProofPath == null &&
                        !state.isUploadingIdProof) ...[
                      UploadFileWidget(
                        title: 'Upload',
                        subTitle:
                            '  Allowed file types are JPG, JPEG, PDF & PNG',
                        onTap: () => viewModel.uploadIdProof(context, ref),
                        borderColor: AppColors.brandNeutral400,
                      ),
                    ] else if (state.isUploadingIdProof ||
                        state.idProofPath != null) ...[
                      SelectedDocumentListItem(
                        file: state.idProofDocument ??
                            EMDocumentEntity(
                              documentId: "uploading",
                              title: state.idProofPath != null
                                  ? "id_proof.pdf"
                                  : "Uploading...",
                              status: state.idProofPath != null
                                  ? "uploaded"
                                  : "uploading",
                              createdDate: DateTime.now(),
                              fileData: "",
                              sectionIndex: 0,
                            ),
                        progress: state.progressMap['id_proof'] ?? 0.0,
                        onRemoveDocument: (value) => viewModel.removeIdProof(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            ApplicantEnrolmentFooterWidget(
              onCancel: onCancel ?? () {},
              onProceed: onProceed ?? () {},
              isProceedEnabled: state.isStep2Valid,
              disclaimerText:
                  'Section 71 of IT Act stipulates that if anyone makes a misrepresentation or suppresses any material fact from the CCA or CA for obtaining any DSC such person shall be punishable with imprisonment up to 2 years or with fine up to one lakh rupees or with both.',
            ),
          ],
        ),
      ),
    );
  }
}
