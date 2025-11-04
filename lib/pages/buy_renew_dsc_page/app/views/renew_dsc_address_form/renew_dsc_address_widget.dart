import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/zip_code_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/providers/buy_renew_dsc_provider.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/views/renew_dsc_address_form/renew_dsc_address_provider.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/views/renew_dsc_address_form/widgets/buy_dsc_address_info_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

class RenewDscAddressWidget extends ConsumerWidget {
  const RenewDscAddressWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final parentViewModel = ref.read(buyRenewDscProvider.notifier);
    final parentState = ref.watch(buyRenewDscProvider);
    final addressState = ref.watch(renewDscAddressProvider);
    final addressViewModel = ref.read(renewDscAddressProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            // Header with back button
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  icon: SvgPicture.asset(AppIcons.leftArrowIcon),
                  onPressed: parentViewModel.handleBack,
                ),
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    H1Medium(
                      text: 'Hi ${addressState.name}',
                      color: AppColors.brandNeutral900,
                    ),
                    const SizedBox(height: 4),
                    B3Medium(
                      text: 'Welcome to our easy way of purchasing DSC',
                      color: AppColors.brandNeutral600,
                    ),
                    const SizedBox(height: 24),

                    Row(
                      children: [
                        B3Medium(
                          text: parentState.mobile,
                          color: AppColors.brandNeutral900,
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: parentViewModel.handleMobileNumberEdit,
                          child: SvgPicture.asset(
                            AppIcons.editIcon,
                            width: 18,
                            height: 18,
                            colorFilter: const ColorFilter.mode(
                              AppColors.brandNeutral900,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    B3Medium(
                      text: 'Email*',
                      color: AppColors.brandNeutral900,
                    ),
                    const SizedBox(height: 8),
                    EmailTextFieldWidget(
                      initialText: addressState.email,
                      hasClearTextButton: true,
                      onTextChanged: addressViewModel.updateEmail,
                    ),
                    const SizedBox(height: 10),
                    const Divider(
                      color: AppColors.brandNeutral200,
                      thickness: 1,
                      height: 1,
                    ),
                    const SizedBox(height: 20),

                    Container(
                      width: double.infinity,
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
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 4),
                        child: B4Medium(
                          text:
                              'DSC address may be different from your billing address',
                          color: AppColors.brandNeutral600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    CustomCheckbox(
                      text: 'DSC address is same as billing address',
                      isChecked: addressState.isSameAsBilling,
                      onTap: addressViewModel.toggleSameAsBilling,
                    ),
                    const SizedBox(height: 20),

                    B3Medium(
                      text: 'Billing address line 1*',
                      color: AppColors.brandNeutral900,
                    ),
                    const SizedBox(height: 8),
                    AlphaNumericTextfieldWidget(
                      initialText: addressState.addressLine1,
                      hasClearTextButton: true,
                      onTextChanged: addressViewModel.updateAddressLine1,
                    ),
                    const SizedBox(height: 16),
                    B3Medium(
                      text: 'Billing address line 2',
                      color: AppColors.brandNeutral900,
                    ),
                    const SizedBox(height: 8),
                    AlphaNumericTextfieldWidget(
                      initialText: addressState.addressLine2,
                      hasClearTextButton: true,
                      onTextChanged: addressViewModel.updateAddressLine2,
                    ),
                    const SizedBox(height: 16),

                    TextfieldDropdown<String>(
                      label: 'Country*',
                      hintText: 'Select country',
                      selectedItem: addressState.country,
                      items: addressViewModel.countryOptions,
                      getDisplayText: (c) => c,
                      onItemSelected: addressViewModel.updateCountry,
                    ),
                    const SizedBox(height: 16),

                    B3Medium(
                      text: 'Zip code*',
                      color: AppColors.brandNeutral900,
                    ),
                    const SizedBox(height: 8),
                    ZipCodeTextfieldWidget(
                      initialText: addressState.zipCode,
                      hasClearTextButton: true,
                      onTextChanged: addressViewModel.updateZipCode,
                    ),
                    const SizedBox(height: 16),

                    TextfieldDropdown<String>(
                      label: 'State*',
                      hintText: 'Select state',
                      selectedItem: addressState.state,
                      items: addressViewModel.stateOptions,
                      getDisplayText: (s) => s,
                      onItemSelected: addressViewModel.updateState,
                    ),
                    const SizedBox(height: 16),

                    // ← District dropdown
                    TextfieldDropdown<String>(
                      label: 'District*',
                      hintText: 'Select district',
                      selectedItem: addressState.district,
                      items: addressViewModel.districtOptions,
                      getDisplayText: (d) => d,
                      onItemSelected: addressViewModel.updateDistrict,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            const BuyDscAddressInfoFooter(),
          ],
        ),
      ),
    );
  }
}
