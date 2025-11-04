import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list_item.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/components/upload_file/app/views/upload_file_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/providers/organization_details_di.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_upload_file_step3/dsc_for_organisation_upload_file_step3_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DscForOrganisationUploadFileStep3 extends ConsumerWidget {
  const DscForOrganisationUploadFileStep3({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(organizationDetailsStep3Provider);
    final viewModel = ref.read(organizationDetailsStep3Provider.notifier);
    final organisationState = ref.read(organizationDetailsProvider);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (organisationState.organizationType?.toLowerCase() ==
              'company') ...[
            B1Medium(text: "Authorised signatory details"),
            const SizedBox(height: 20),
            const CustomInfoCard(
              items: [
                InfoItem(label: "Name", value: "Rajiv S. Kakati"),
                InfoItem(label: "Email", value: "rajiv.k@emudhra.com"),
                InfoItem(label: "Mobile", value: "+91 84119 87231"),
              ],
            ),
            const SizedBox(height: 20),
          ],
          B1Medium(text: "Organisation/ Signatory documents"),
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

          if (organisationState.organizationType?.toLowerCase() ==
              'company') ...[
            Row(
              children: [
                B3Medium(
                    text: 'Recent bank statement/Bank certificate*',
                    color: AppColors.brandNeutral900),
                const SizedBox(width: 6),
                SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
              ],
            ),
            const SizedBox(height: 8),
            if (state.bankStatement == null &&
                !state.isUploadingBankStatement) ...[
              UploadFileWidget(
                title: 'Upload',
                subTitle: '  Allowed file types are JPG, JPEG, PDF & PNG',
                onTap: () => viewModel.uploadBankStatement(context, ref),
                borderColor: AppColors.brandNeutral400,
              ),
            ] else if (state.isUploadingBankStatement ||
                state.bankStatement != null) ...[
              SelectedDocumentListItem(
                file: state.bankStatement ??
                    EMDocumentEntity(
                      documentId: "uploading",
                      title: "Uploading...",
                      status: "uploading",
                      createdDate: DateTime.now(),
                      fileData: "",
                      sectionIndex: 0,
                    ),
                progress: state.progressMap['bank_statement'] ?? 0.0,
                onRemoveDocument: (value) => viewModel.removeBankStatement(ref),
              ),
            ],
            const SizedBox(height: 20),
          ],

          if (organisationState.organizationType?.toLowerCase() ==
              'company') ...[
            Row(
              children: [
                B3Medium(
                    text: 'Organisation PAN*',
                    color: AppColors.brandNeutral900),
                const SizedBox(width: 6),
                SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
              ],
            ),
            const SizedBox(height: 8),
            if (state.pan == null && !state.isUploadingPan) ...[
              UploadFileWidget(
                title: 'Upload',
                subTitle: 'Allowed file types are JPG, JPEG, PDF & PNG',
                onTap: () => viewModel.uploadPAN(context, ref),
                borderColor: AppColors.brandNeutral400,
              ),
            ] else if (state.isUploadingPan || state.pan != null) ...[
              SelectedDocumentListItem(
                file: state.pan ??
                    EMDocumentEntity(
                      documentId: "uploading",
                      title: "Uploading...",
                      status: "uploading",
                      createdDate: DateTime.now(),
                      fileData: "",
                      sectionIndex: 0,
                    ),
                progress: state.progressMap['pan'] ?? 0.0,
                onRemoveDocument: (value) => viewModel.removePAN(ref),
              ),
            ],
            const SizedBox(height: 20),

            Row(
              children: [
                B3Medium(
                    text: 'Incorporation/Registration certificate*',
                    color: AppColors.brandNeutral900),
                const SizedBox(width: 6),
                SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
              ],
            ),
            const SizedBox(height: 8),
            if (state.incorporationCertificate == null &&
                !state.isUploadingIncorporationCertificate) ...[
              UploadFileWidget(
                title: 'Upload',
                subTitle: 'Allowed file types are JPG, JPEG, PDF & PNG',
                onTap: () =>
                    viewModel.uploadIncorporationCertificate(context, ref),
                borderColor: AppColors.brandNeutral400,
              ),
            ] else if (state.isUploadingIncorporationCertificate ||
                state.incorporationCertificate != null) ...[
              SelectedDocumentListItem(
                file: state.incorporationCertificate ??
                    EMDocumentEntity(
                      documentId: "uploading",
                      title: "Uploading...",
                      status: "uploading",
                      createdDate: DateTime.now(),
                      fileData: "",
                      sectionIndex: 0,
                    ),
                progress: state.progressMap['incorporation_certificate'] ?? 0.0,
                onRemoveDocument: (value) =>
                    viewModel.removeIncorporationCertificate(ref),
              ),
            ],
            const SizedBox(height: 20),
          ],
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

          if (organisationState.organizationType?.toLowerCase() !=
              'company') ...[
            const Divider(color: Colors.grey, thickness: 0.5),
            const SizedBox(height: 20),
            B1Medium(text: "Additional documents"),
            const SizedBox(height: 20),

            TextfieldDropdown(
              label: "Signed HSM declaration letter*",
              hintText: "Select document type",
              selectedItem: state.hsmDeclarationType,
              items: const [
                'Proof of address',
                'Proof of identity',
                'Proof of registration',
              ],
              getDisplayText: (item) => item,
              onItemSelected: (selected) {
                viewModel.updateHsmDeclarationType(selected, ref);
              },
            ),
            const SizedBox(height: 8),
            if (state.hsmDeclaration == null &&
                !state.isUploadingHsmDeclaration) ...[
              UploadFileWidget(
                title: 'Upload',
                subTitle: '  Allowed file types are JPG, JPEG, PDF & PNG',
                onTap: () => viewModel.uploadHsmDeclaration(context, ref),
                borderColor: AppColors.brandNeutral400,
              ),
            ] else if (state.isUploadingHsmDeclaration ||
                state.hsmDeclaration != null) ...[
              SelectedDocumentListItem(
                file: state.hsmDeclaration ??
                    EMDocumentEntity(
                      documentId: "uploading",
                      title: "Uploading...",
                      status: "uploading",
                      createdDate: DateTime.now(),
                      fileData: "",
                      sectionIndex: 0,
                    ),
                progress: state.progressMap['hsm_declaration'] ?? 0.0,
                onRemoveDocument: (value) =>
                    viewModel.removeHsmDeclaration(ref),
              ),
            ],
            const SizedBox(height: 16),

            Row(
              children: [
                SvgPicture.asset(
                  AppIcons.downloadIcon,
                  width: 20,
                  height: 20,
                  colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600,
                    BlendMode.srcIn,
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => viewModel.downloadHsmTemplate(),
                  child: H4Medium(
                    text: "HSM declaration template",
                    color: AppColors.brandPrimary600,
                  ),
                ),
              ],
            ),
          ]
        ],
      ),
    );
  }
}
