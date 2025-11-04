import 'package:em_signer_flutter/commons/components/custom_bottom_sheets/signatory_info_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/providers/organization_applicant_provider.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_step_1/organization_applicant_step_1_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_step_1/widget/verify_applicant.dart';

class OrganizationApplicantStepOneWidget extends ConsumerWidget {
  const OrganizationApplicantStepOneWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(organizationApplicantStepOneProvider);
    final viewModel = ref.read(organizationApplicantStepOneProvider.notifier);

    final parentState = ref.watch(organizationApplicantProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                child: !state.isMobileField
                    ? const VerifyApplicant()
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          B1Medium(
                            text: 'Authorised signatory information',
                            color: AppColors.brandNeutral900,
                          ),
                          const SizedBox(height: 16),
                          GestureDetector(
                            onTap: () {
                              openCustomBottomSheet(
                                context: context,
                                child: SignatoryInfoBottomSheet(
                                  organisationEntity: parentState.applicantEntity!,
                                ),
                              );
                            },
                            child: CustomInfoCard(
                              items: [
                                InfoItem(
                                    label: 'Name', value: parentState.applicantEntity?.name ?? ''),
                                InfoItem(
                                    label: 'Email',
                                    value: parentState.applicantEntity?.email ?? ''),
                                InfoItem(
                                    label: 'Mobile', value: parentState.applicantEntity?.mobile ?? ''),
                              ],
                            ),
                          ),
                          const SizedBox(height: 32),
                          B1Medium(
                              text: 'Authenticate',
                              color: AppColors.brandNeutral900),
                          const SizedBox(height: 8),
                          B3Medium(
                            text:
                                '4–digit code will be sent to your registered mobile number',
                            color: AppColors.brandNeutral500,
                          ),
                          const SizedBox(height: 24),
                          B4Medium(
                              text: 'Mobile*',
                              color: AppColors.brandNeutral900),
                          const SizedBox(height: 8),
                          MobileTextFieldWidget(
                            initialText: state.mobileNumber,
                            onTextChanged: viewModel.updateMobile,
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                width: double.infinity,
                child: SolidButtonWidget(
                  label: !state.isMobileField ? 'Submit' : 'Get OTP',
                  isEnabled: viewModel.isFormValid(),
                  isLoading: state.isLoading,
                  onPressed: state.isMobileField
                      ? viewModel.getOtp
                      : viewModel.submit,
                ),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}