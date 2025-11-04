import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/date_picker_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/zip_code_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/providers/organization_details_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class OrganizationAddressForm extends ConsumerWidget {
  const OrganizationAddressForm({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(organizationDetailsProvider);
    final viewModel = ref.read(organizationDetailsProvider.notifier);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(color: Colors.grey, thickness: 0.5),
        const SizedBox(height: 24),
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
                      'This Organisation is not enroled with eMudhra. Please enter\n the details below to enrol.',
                  color: AppColors.brandNeutral900,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        B3Medium(text: 'Address line 1*', color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          hintText: 'House number/building/floor',
          initialText: state.addressLine1 ?? '',
          onTextChanged: (val) =>
              viewModel.updateAddressField(addressLine1: val),
        ),
        const SizedBox(height: 20),
        B3Medium(text: 'Address line 2*', color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          hintText: 'City/area/landmark',
          initialText: state.addressLine2 ?? '',
          onTextChanged: (val) =>
              viewModel.updateAddressField(addressLine2: val),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            B3Medium(text: 'Postal code*', color: AppColors.brandNeutral900),
            const SizedBox(width: 6),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 8),
        ZipCodeTextfieldWidget(
          hintText: 'Enter postal code',
          initialText: state.addressPostalCode ?? '',
          onTextChanged: (val) =>
              viewModel.updateAddressField(addressPostalCode: val),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            B3Medium(text: 'State*', color: AppColors.brandNeutral900),
            const SizedBox(width: 6),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          hintText: 'Enter state',
          initialText: state.addressState ?? '',
          onTextChanged: (val) =>
              viewModel.updateAddressField(addressState: val),
        ),
        const SizedBox(height: 20),
        TextfieldDropdown<String>(
          label: 'City*',
          hintText: 'Select city here',
          selectedItem: state.addressCity ?? '',
          items: const [
            'Bangalore',
            'Chennai',
            'Delhi',
            'Mumbai',
            'Kolkata',
            'Hyderabad',
            'Pune',
            'Ahmedabad',
            'Jaipur',
            'Lucknow',
          ],
          getDisplayText: (item) => item,
          onItemSelected: (selected) {
            viewModel.updateAddressField(addressCity: selected);
          },
        ),
        const SizedBox(height: 20),
        TextfieldDropdown<String>(
          label: 'Country*',
          hintText: 'Select country here',
          selectedItem: state.addressCountry ?? '',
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
            viewModel.updateAddressField(addressCountry: selected);
          },
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            B3Medium(
                text: 'Incorporation date*', color: AppColors.brandNeutral900),
            const SizedBox(width: 6),
            SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
          ],
        ),
        const SizedBox(height: 8),
        DatePickerTextField(
          hintText: 'select date',
          initialText: state.incorporationDate, 
          dateFormat: 'dd MMM yyyy',
          onTextChanged: (val) =>
              viewModel.updateAddressField(incorporationDate: val),
        ),
      ],
    );
  }
}
