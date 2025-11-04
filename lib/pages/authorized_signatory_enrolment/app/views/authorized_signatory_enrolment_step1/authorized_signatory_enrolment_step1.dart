import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/pan_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/providers/authorized_signatory_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step1/organization_address_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AuthorizedSignatoryEnrolmentForm extends ConsumerWidget {
  const AuthorizedSignatoryEnrolmentForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authorizedSignatoryProvider);
    final viewModel = ref.read(authorizedSignatoryProvider.notifier);

    return Container(
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 11, vertical: 5.5),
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
                      text: 'Class type: Class 3  |  User type: Organisation',
                      color: AppColors.brandNeutral900,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                B3Medium(text: 'GSTIN', color: AppColors.brandNeutral900),
                const SizedBox(width: 6),
                SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
              ],
            ),
            const SizedBox(height: 8),
            AlphaNumericTextfieldWidget(
              hintText: 'Enter GSTIN',
              initialText: state.gstin ?? '', // Add this line
              onTextChanged: (val) => viewModel.updateField(gstin: val),
            ),
            const SizedBox(height: 12),
            CustomCheckbox(
              onTap: viewModel.toggleCheckbox,
              text: 'This organisation is not registered for GST',
              isChecked: state.isChecked,
            ),
            const SizedBox(height: 24),
            if (state.showAdditionalOrganisationFields) ...[
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 5.5),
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
                            ' This Organisation is not enroled with eMudhra. Please enter the details below to enrol.',
                        color: AppColors.brandNeutral900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              _buildLabeledField(
                'Organisation legal name*',
                'Enter name here',
                initialValue: state.legalName, // Add this parameter
                onChanged: (val) => viewModel.updateField(legalName: val),
              ),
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
              PanTextFieldWidget(
                initialText: state.pan ?? '', // Add this line
                onTextChanged: (val) => viewModel.updateField(pan: val),
              ),
              const SizedBox(height: 12),
              TextfieldDropdown<String>(
                label: 'Organisation type*',
                hintText: 'Select type here',
                selectedItem: state.organizationType ?? '',
                items: const [
                  'Private Limited',
                  'Public Limited',
                  'Partnership Firm',
                  'LLP',
                  'Proprietorship',
                ],
                getDisplayText: (item) => item,
                onItemSelected: (selected) {
                  viewModel.updateField(organizationType: selected);
                },
              ),
              const SizedBox(height: 12),
              const SizedBox(height: 24),
              const OrganizationAddressForm(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLabeledField(String label, String hint,
      {String? initialValue, required void Function(String) onChanged}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            B3Medium(text: label, color: AppColors.brandNeutral900),
            const SizedBox(width: 6),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          hintText: hint,
          initialText: initialValue ?? '',
          onTextChanged: onChanged,
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}
