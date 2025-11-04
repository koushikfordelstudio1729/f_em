import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/components/document_uploader/app/views/selected_documents_list_item.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/upload_file/app/views/upload_file_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/custom_radio_button_widget.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/providers/claim_commission_provider.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/views/widgets/bank_details_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ClaimCommissionBankAccountDetailsPage extends ConsumerWidget {
  const ClaimCommissionBankAccountDetailsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(claimCommissionProvider);
    final viewModel = ref.read(claimCommissionProvider.notifier);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerLeft,
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: SvgPicture.asset(
                    AppIcons.leftArrowIcon,
                    width: 24,
                    height: 24,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      H1Medium(text: 'Claim commission'),
                      const SizedBox(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          B1Medium(text: 'Bank account details'),
                          GestureDetector(
                            onTap: () {
                              openCustomBottomSheet(
                                context: context,
                                child: const BankDetailsBottomsheet(),
                              );
                            },
                            child: B3Medium(
                              text: 'Edit details',
                              color: AppColors.brandPrimary600,
                            ),
                          ),
                        ],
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
                                    'Please verify your bank account details for the claim refund. To edit your details, click the "Edit" button',
                                color: AppColors.brandNeutral900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      CustomInfoCard(
                        items: [
                          InfoItem(
                            label: 'Account number',
                            value: state.accountNumber,
                          ),
                          InfoItem(
                            label: 'IFSC code',
                            value: state.ifscCode,
                          ),
                          InfoItem(
                            label: 'Beneficiary name',
                            value: state.beneficiaryName,
                          ),
                        ],
                        iconAsset: AppIcons.infoIcon,
                      ),
                      const SizedBox(height: 24),
                      CustomInfoCard(
                        items: [
                          InfoItem(
                            label: 'Eligible to claim',
                            value: state.eligibleAmount,
                          ),
                          InfoItem(
                            label: 'Partner ID:',
                            value: state.partnerId,
                          ),
                          InfoItem(
                            label: 'Partner name',
                            value: state.partnerName,
                          ),
                        ],
                        iconAsset: "",
                      ),
                      const SizedBox(height: 20),
                      B3Medium(
                        text: "Claim amount*",
                        color: AppColors.brandNeutral900,
                      ),
                      const SizedBox(height: 8),
                      NumericTextfieldWidget(
                        initialText: state.claimAmount,
                        hintText: "Enter claim amount",
                        hasClearTextButton: true,
                        onTextChanged: (val) {
                          viewModel.updateClaimAmount(val);
                        },
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          B3Medium(
                            text: "Upload",
                            color: AppColors.brandNeutral900,
                          ),
                          const SizedBox(width: 6),
                          SvgPicture.asset(
                            AppIcons.infoIcon,
                            width: 16,
                            height: 16,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      CustomRadioButtonWidget(
                        title: 'Upload invoice',
                        value: 'Upload invoice',
                        selectedValue: state.uploadType,
                        onChanged: (value) {
                          viewModel.updateUploadType(value);
                        },
                      ),
                      CustomRadioButtonWidget(
                        title: 'Invoice number',
                        value: 'Invoice number',
                        selectedValue: state.uploadType,
                        onChanged: (value) {
                          viewModel.updateUploadType(value);
                        },
                      ),
                      const SizedBox(height: 20),
                      if (state.uploadType == 'Invoice number') ...[
                        B3Medium(
                          text: "Invoice number*",
                          color: AppColors.brandNeutral900,
                        ),
                        const SizedBox(height: 8),
                        AlphaNumericTextfieldWidget(
                          initialText: state.invoiceNumber,
                          hintText: "Enter invoice number",
                          hasClearTextButton: true,
                          onTextChanged: (val) {
                            viewModel.updateInvoiceNumber(val);
                          },
                        ),
                        const SizedBox(height: 20),
                      ],
                      if (state.uploadType == 'Upload invoice') ...[
                        Row(
                          children: [
                            B3Medium(
                              text: "Upload invoice*",
                              color: AppColors.brandNeutral900,
                            ),
                            const SizedBox(width: 6),
                            SvgPicture.asset(
                              AppIcons.infoIcon,
                              width: 16,
                              height: 16,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (state.uploadedInvoice == null &&
                            !state.isUploadingInvoice) ...[
                          UploadFileWidget(
                            title: 'Upload',
                            subTitle:
                                'Allowed file types are JPG, JPEG, PDF & PNG',
                            onTap: () => viewModel.uploadInvoiceFile(context),
                            borderColor: AppColors.brandNeutral400,
                          ),
                        ] else if (state.isUploadingInvoice ||
                            state.uploadedInvoice != null) ...[
                          SelectedDocumentListItem(
                            file: state.uploadedInvoice ??
                                EMDocumentEntity(
                                  documentId: "uploading",
                                  title: "Uploading...",
                                  status: "uploading",
                                  createdDate: DateTime.now(),
                                  fileData: "",
                                  sectionIndex: 0,
                                ),
                            progress: state.progressMap['invoice'] ?? 0.0,
                            onRemoveDocument: (value) =>
                                viewModel.removeUploadedInvoice(),
                          ),
                        ],
                        const SizedBox(height: 20),
                      ],
                    ],
                  ),
                ),
              ),
              CustomCheckbox(
                isChecked: state.isTermsAccepted,
                onTap: () {
                  viewModel.toggleTermsAcceptance();
                },
                showFullText: true,
                showReadMore: false,
                text:
                    "I am submitting the above details to verify and claim the specified base commission amount.",
                onToggleReadMore: () {},
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: SolidButtonWidget(
                      label: state.isSubmitting ? 'Submitting...' : 'Submit',
                      onPressed: viewModel.isFormValid && !state.isSubmitting
                          ? () async {
                              await viewModel.submitClaimForm();
                            }
                          : null,
                      isEnabled: viewModel.isFormValid && !state.isSubmitting,
                      isLoading: state.isSubmitting,
                      backgroundColor: AppColors.brandPrimary600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const FooterWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
