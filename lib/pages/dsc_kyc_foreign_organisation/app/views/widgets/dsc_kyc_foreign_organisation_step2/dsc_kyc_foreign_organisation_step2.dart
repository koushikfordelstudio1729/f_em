import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list_item.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/upload_file/app/views/upload_file_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step2/dsc_kyc_foreign_organisation_step2_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class DscKycForeignOrganisationStep2 extends ConsumerWidget {
  const DscKycForeignOrganisationStep2({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dscKycForeignOrganisationStep2Provider);
    final viewModel = ref.read(dscKycForeignOrganisationStep2Provider.notifier);

    Widget buildUploadSection({
      required String label,
      required String infoIcon,
      required EMDocumentEntity? file,
      required bool isUploading,
      required String progressKey,
      required VoidCallback onUpload,
      required void Function() onRemove,
      required String allowedTypes,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              B3Medium(text: label, color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          if (file == null && !isUploading) ...[
            UploadFileWidget(
              title: 'Upload',
              subTitle: 'Allowed file types: $allowedTypes',
              onTap: onUpload,
              borderColor: AppColors.brandNeutral400,
            ),
          ] else ...[
            SelectedDocumentListItem(
              file: file ??
                  EMDocumentEntity(
                    documentId: 'uploading',
                    title: 'Uploading...',
                    status: 'uploading',
                    createdDate: DateTime.now(),
                    fileData: '',
                    sectionIndex: 0,
                  ),
              progress: state.progressMap[progressKey] ?? 0.0,
              onRemoveDocument: (_) => onRemove(),
            ),
          ],
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          buildUploadSection(
            label: 'Applicant photo*',
            infoIcon: AppIcons.infoIcon,
            file: state.applicantPhoto,
            isUploading: state.isUploadingApplicantPhoto,
            progressKey: 'applicant_photo',
            onUpload: () => viewModel.uploadApplicantPhoto(context, ref),
            onRemove: () => viewModel.removeApplicantPhoto(),
            allowedTypes: 'JPG, PNG',
          ),
          const SizedBox(height: 20),
          buildUploadSection(
            label: 'Organisation ID proof*',
            infoIcon: AppIcons.infoIcon,
            file: state.organisationIdProof,
            isUploading: state.isUploadingOrganisationIdProof,
            progressKey: 'organisation_id_proof',
            onUpload: () => viewModel.uploadOrganisationIdProof(context, ref),
            onRemove: () => viewModel.removeOrganisationIdProof(),
            allowedTypes: 'JPG, JPEG, PDF, PNG',
          ),
          const SizedBox(height: 20),
          buildUploadSection(
            label: 'Organisation address proof*',
            infoIcon: AppIcons.infoIcon,
            file: state.organisationAddressProof,
            isUploading: state.isUploadingOrganisationAddressProof,
            progressKey: 'organisation_address_proof',
            onUpload: () =>
                viewModel.uploadOrganisationAddressProof(context, ref),
            onRemove: () => viewModel.removeOrganisationAddressProof(),
            allowedTypes: 'JPG, JPEG, PDF, PNG',
          ),
          const SizedBox(height: 20),
          buildUploadSection(
            label: 'Authorisation letter*',
            infoIcon: AppIcons.infoIcon,
            file: state.authorisationLetter,
            isUploading: state.isUploadingAuthorisationLetter,
            progressKey: 'authorisation_letter',
            onUpload: () => viewModel.uploadAuthorisationLetter(context, ref),
            onRemove: () => viewModel.removeAuthorisationLetter(),
            allowedTypes: 'JPG, JPEG, PDF, PNG',
          ),
          const SizedBox(height: 20),
          buildUploadSection(
            label: 'Registration/Incorporation document*',
            infoIcon: AppIcons.infoIcon,
            file: state.registrationDocument,
            isUploading: state.isUploadingRegistrationDocument,
            progressKey: 'registration_document',
            onUpload: () => viewModel.uploadRegistrationDocument(context, ref),
            onRemove: () => viewModel.removeRegistrationDocument(),
            allowedTypes: 'JPG, JPEG, PDF, PNG',
          ),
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
                        'Please make sure that any uploaded document is fully readable, and the consolidated size of above uploaded files should not exceed 10MB.',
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
