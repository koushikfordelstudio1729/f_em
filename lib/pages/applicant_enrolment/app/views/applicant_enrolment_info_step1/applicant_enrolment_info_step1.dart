// applicant_enrolment_info_step1.dart
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/date_picker_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/pan_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/providers/applicant_enrolment_provider.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_info_step1/applicant_enrolment_step1_di.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/applicant_enrolment_footer_widget.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/form_field_label_widget.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/custom_radio_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApplicantEnrolmentInfoStep1 extends ConsumerWidget {
  final VoidCallback onCancel;
  final VoidCallback onProceed;

  const ApplicantEnrolmentInfoStep1({
    super.key,
    required this.onCancel,
    required this.onProceed,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(applicantEnrolmentStep1Provider);
    final viewModel = ref.read(applicantEnrolmentStep1Provider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: state.showFullForm
                    ? _buildFullForm(context, state, viewModel)
                    : _buildPanForm(context, state, viewModel),
              ),
            ),
            ApplicantEnrolmentFooterWidget(
              onCancel: onCancel,
              onProceed: () {
                if (state.showFullForm && state.isStep1Valid) {
                  // Push Step 1 data to global store
                  final globalViewModel =
                      ref.read(applicantEnrolmentProvider.notifier);
                  globalViewModel.setStep1Data(state.getFormData());
                  onProceed();
                } else if (!state.showFullForm && state.isBasicPanValid) {
                  viewModel.showFullForm();
                }
              },
              isProceedEnabled: state.showFullForm
                  ? state.isStep1Valid
                  : state.isBasicPanValid,
              disclaimerText:
                  'Section 71 of IT Act stipulates that if anyone makes a misrepresentation or suppresses any material fact from the CCA or CA for obtaining any DSC such person shall be punishable with imprisonment up to 2 years or with fine up to one lakh rupees or with both.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanForm(context, state, viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        const FormFieldLabelWidget(
          label: 'Applicant PAN*',
          hasInfoIcon: true,
        ),
        const SizedBox(height: 8),
        PanTextFieldWidget(
          initialText: state.pan,
          hasClearTextButton: true,
          onTextChanged: viewModel.setPan,
          hasError: state.panErrorMessage != null,
        ),
        if (state.panErrorMessage != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: B4Regular(
              text: state.panErrorMessage!,
              color: AppColors.error,
            ),
          ),
        ],
        const SizedBox(height: 24),
        SizedBox(height: MediaQuery.of(context).size.height * 0.1),
      ],
    );
  }

  Widget _buildFullForm(context, state, viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),

        // PAN Field (readonly in full form)
        const FormFieldLabelWidget(
          label: 'Applicant PAN*',
          hasInfoIcon: true,
        ),
        const SizedBox(height: 8),
        PanTextFieldWidget(
          initialText: state.pan,
          hasClearTextButton: false,
          readOnly: true,
          onTextChanged: viewModel.setPan,
          hasError: state.panErrorMessage != null,
        ),
        if (state.panErrorMessage != null) ...[
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: B4Regular(
              text: state.panErrorMessage!,
              color: AppColors.error,
            ),
          ),
        ],
        const SizedBox(height: 20),

        // Message with dashed border
        DecoratedBox(
          decoration: ShapeDecoration(
            color: AppColors.brandSecondary50,
            shape: DashedBorder(
              color: AppColors.brandSecondary300,
              strokeWidth: 1,
              dashWidth: 5,
              dashSpace: 3,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Container(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: B4Regular(
                    text:
                        'This Organisation is not enrolled with eMudhra, Please enter the correct Name or Email.',
                    color: AppColors.brandNeutral600,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),

        // Full Name Field
        const FormFieldLabelWidget(
          label: 'Full name*',
          hasInfoIcon: true,
        ),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: state.fullName,
          hasClearTextButton: true,
          onTextChanged: viewModel.setFullName,
        ),
        const SizedBox(height: 20),

        // Organisation Field
        const FormFieldLabelWidget(
          label: 'Organisation/unit/department*',
          hasInfoIcon: true,
        ),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: state.organizationDepartment,
          hasClearTextButton: true,
          onTextChanged: viewModel.setOrganizationDepartment,
        ),
        const SizedBox(height: 20),

        // Employee ID Field
        const FormFieldLabelWidget(
          label: 'Employee ID*',
          hasInfoIcon: true,
        ),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: state.employeeId,
          hasClearTextButton: true,
          onTextChanged: viewModel.setEmployeeId,
        ),
        const SizedBox(height: 24),

        const Divider(color: AppColors.brandNeutral300, height: 1),
        const SizedBox(height: 24),

        // Mobile Number Field
        const FormFieldLabelWidget(
          label: 'Mobile number*',
          hasInfoIcon: true,
        ),
        const SizedBox(height: 8),
        MobileTextFieldWidget(
          initialText: state.mobileNumber,
          hasClearTextButton: true,
          countryCode: '+91',
          onTextChanged: viewModel.setMobileNumber,
        ),
        const SizedBox(height: 20),

        // Email ID Field
        const FormFieldLabelWidget(
          label: 'Email ID*',
          hasInfoIcon: true,
        ),
        const SizedBox(height: 8),
        EmailTextFieldWidget(
          initialText: state.emailId,
          hasClearTextButton: true,
          onTextChanged: viewModel.setEmailId,
        ),
        const SizedBox(height: 20),

        // Date of Birth Field
        const FormFieldLabelWidget(
          label: 'Date of birth*',
          hasInfoIcon: true,
        ),
        const SizedBox(height: 8),
        DatePickerTextField(
          hintText: 'Select date',
          dateFormat: 'dd MMM yyyy',
          initialText: state.dateOfBirth.isNotEmpty ? state.dateOfBirth : null,
          onTextChanged: viewModel.setDateOfBirth,
        ),
        const SizedBox(height: 20),

        // Gender Field
        const FormFieldLabelWidget(
          label: 'Gender*',
          hasInfoIcon: true,
        ),
        const SizedBox(height: 8),
        Column(
          children: [
            CustomRadioButtonWidget(
              title: 'Male',
              value: 'Male',
              selectedValue: state.gender,
              onChanged: viewModel.setGender,
            ),
            CustomRadioButtonWidget(
              title: 'Female',
              value: 'Female',
              selectedValue: state.gender,
              onChanged: viewModel.setGender,
            ),
            CustomRadioButtonWidget(
              title: 'Others',
              value: 'Others',
              selectedValue: state.gender,
              onChanged: viewModel.setGender,
            ),
          ],
        ),
        const SizedBox(height: 58),
      ],
    );
  }
}
