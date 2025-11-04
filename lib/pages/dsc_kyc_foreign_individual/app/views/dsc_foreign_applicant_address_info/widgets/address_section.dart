import 'package:em_signer_flutter/commons/components/textfield/app/views/zip_code_textfield_widget.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/domain/entities/address_entity.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';

class AddressSection extends StatelessWidget {
  final String title;
  final AddressEntity address;
  final AddressType addressType;
  final void Function(AddressEntity updatedAddress) onChanged;
  final List<String> countryOptions;
  final List<String> stateOptions;
  final List<String> districtOptions;

  const AddressSection({
    super.key,
    required this.title,
    required this.address,
    required this.addressType,
    required this.onChanged,
    required this.countryOptions,
    required this.stateOptions,
    required this.districtOptions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(
            text: '$title address line 1*', color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: address.addressLine1,
          hintText: 'House number/building/floor',
          hasClearTextButton: true,
          onTextChanged: (val) =>
              onChanged(address.copyWith(addressLine1: val)),
        ),
        const SizedBox(height: 16),
        B3Medium(
            text: '$title address line 2*', color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        AlphaNumericTextfieldWidget(
          initialText: address.addressLine2,
          hintText: 'City/area/landmark',
          hasClearTextButton: true,
          onTextChanged: (val) =>
              onChanged(address.copyWith(addressLine2: val)),
        ),
        const SizedBox(height: 16),
        TextfieldDropdown<String>(
          label: 'Country*',
          hintText:
              countryOptions.isNotEmpty ? 'e.g. ${countryOptions.first}' : '',
          selectedItem: address.country,
          items: countryOptions,
          getDisplayText: (c) => c,
          onItemSelected: (val) => onChanged(address.copyWith(country: val)),
        ),
        const SizedBox(height: 16),
        B3Medium(text: 'Zip code*', color: AppColors.brandNeutral900),
        const SizedBox(height: 8),
        ZipCodeTextfieldWidget(
          initialText: address.zipCode,
          hintText: 'Postal code/zip code',
          hasClearTextButton: true,
          onTextChanged: (val) => onChanged(address.copyWith(zipCode: val)),
        ),
        const SizedBox(height: 16),
        TextfieldDropdown<String>(
          label: 'State*',
          hintText: stateOptions.isNotEmpty ? 'e.g. ${stateOptions.first}' : '',
          selectedItem: address.state,
          items: stateOptions,
          getDisplayText: (s) => s,
          onItemSelected: (val) => onChanged(address.copyWith(state: val)),
        ),
        const SizedBox(height: 16),
        TextfieldDropdown<String>(
          label: 'District*',
          hintText:
              districtOptions.isNotEmpty ? 'e.g. ${districtOptions.first}' : '',
          selectedItem: address.district,
          items: districtOptions,
          getDisplayText: (d) => d,
          onItemSelected: (val) => onChanged(address.copyWith(district: val)),
        ),
      ],
    );
  }
}
