import 'package:em_signer_flutter/commons/components/radio_button/custom_radio_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/date_picker_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/pan_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step1/dsc_kyc_foreign_organisation_step1_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class DscKycForeignOrganisationStep1Form extends ConsumerWidget {
  const DscKycForeignOrganisationStep1Form({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dscKycForeignOrganisationStep1Provider);
    final viewModel = ref.read(dscKycForeignOrganisationStep1Provider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 20),
        const Divider(
          color: Colors.grey,
          thickness: 0.5,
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
                      'This Organisation is not enroled with eMudhra. Please enter the details below to enrol.',
                  color: AppColors.brandNeutral900,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        B4Medium(text: "Full name*", color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: state.fullName,
          hasClearTextButton: true,
          onTextChanged: (val) {
            viewModel.updateFullName(val);
          },
        ),
        const SizedBox(height: 20),
        B4Medium(text: "Email*", color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        EmailTextFieldWidget(
          initialText: state.email,
          hasClearTextButton: true,
          onTextChanged: (val) {
            viewModel.updateEmail(val);
          },
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            B4Medium(
                text: "Organisation unit/department*",
                color: AppColors.brandNeutral900),
            const SizedBox(width: 6),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: state.organisationUnit,
          hasClearTextButton: true,
          onTextChanged: (val) {
            viewModel.updateOrganisationUnit(val);
          },
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            B4Medium(text: "PAN", color: AppColors.brandNeutral900),
            const SizedBox(width: 6),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 8),
        PanTextFieldWidget(
          initialText: state.pan,
          hasClearTextButton: true,
          onTextChanged: (val) {
            viewModel.updatePan(val);
          },
        ),
        const SizedBox(height: 20),
        B4Medium(
          text: 'Date of birth*',
        ),
        const SizedBox(height: 8),
        DatePickerTextField(
          hintText: 'Select date',
          dateFormat: 'dd MMM yyyy',
          initialText: state.dateOfBirth,
          onTextChanged: (val) {
            viewModel.updateDateOfBirth(val);
          },
        ),
        const SizedBox(height: 20),
        CustomRadioGroupWidget<String>(
          title: 'Gender',
          isRequired: true,
          groupValue: state.gender,
          onChanged: (val) => {if (val != null) viewModel.updateGender(val)},
          infoIcon: SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          options: const [
            RadioOption(value: 'Male', label: 'Male'),
            RadioOption(value: 'Female', label: 'Female'),
            RadioOption(value: 'Others', label: 'Others'),
          ],
        ),
        const SizedBox(height: 20),
        const Divider(
          color: Colors.grey,
          thickness: 0.5,
        ),
        const SizedBox(height: 20),
        B4Medium(text: "Address line 1*", color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: state.addressLine1,
          hasClearTextButton: true,
          onTextChanged: (val) {
            viewModel.updateAddressLine1(val);
          },
        ),
        const SizedBox(height: 20),
        B4Medium(text: "Address line 2*", color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: state.addressLine2,
          hasClearTextButton: true,
          onTextChanged: (val) {
            viewModel.updateAddressLine2(val);
          },
        ),
        const SizedBox(height: 20),
        TextfieldDropdown<String>(
          label: 'Country*',
          hintText: 'Select country here',
          selectedItem: state.country,
          items: const [
            'India',
            'United States',
            'United Kingdom',
            'Canada',
            'Australia',
            'Germany',
            'France',
            'Japan',
            'China',
            'Brazil',
          ],
          getDisplayText: (item) => item,
          onItemSelected: (selected) {
            viewModel.updateCountry(selected);
          },
        ),
        const SizedBox(height: 20),
        B4Medium(text: "Zip code*", color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: state.zipCode,
          hasClearTextButton: true,
          onTextChanged: (val) {
            viewModel.updateZipCode(val);
          },
        ),
        const SizedBox(height: 20),
        TextfieldDropdown<String>(
          label: 'State*',
          hintText: 'Select State here',
          selectedItem: state.state,
          items: const [
            'West Bengal',
            'Tamil Nadu',
            'Andhra Pradesh',
            'Telangana',
            'Karnataka',
            'Maharashtra',
            'Gujarat',
            'Madhya Pradesh',
            'Uttar Pradesh',
          ],
          getDisplayText: (item) => item,
          onItemSelected: (selected) {
            viewModel.updateState(selected);
          },
        ),
        const SizedBox(height: 20),
        TextfieldDropdown<String>(
          label: 'District*',
          hintText: 'Select District here',
          selectedItem: state.district,
          items: const [
            'Darjeeling',
            'Nadia',
            'West Midnapore',
            'Jalpaiguri',
            'Howrah',
            'Kolkata',
            'Hooghly',
            'Purba Medinipur',
          ],
          getDisplayText: (item) => item,
          onItemSelected: (selected) {
            viewModel.updateDistrict(selected);
          },
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}
