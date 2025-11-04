import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/components/payment/widget/payment_footer.dart';
import 'package:em_signer_flutter/commons/components/radio_button/custom_radio_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/providers/dsc_kyc_foreign_organisation_di.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/viewmodels/dsc_kyc_foreign_organisation_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class DscKycForeignOrganisationPage extends ConsumerWidget {
  const DscKycForeignOrganisationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dscKycForeignOrganisationProvider);
    final viewModel = ref.read(dscKycForeignOrganisationProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 16.0),
              child: GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24.0,
                height: 24.0,
              ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
                  color: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      B1Medium(text: "Hi Rajiv,"),
                      const SizedBox(height: 4),
                      B3Medium(
                          text: "Welcome to our easy way of purchasing DSC"),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          B3Medium(text: state.phoneNumber),
                          const SizedBox(width: 10),
                          GestureDetector(
                            onTap: () {},
                            child: SvgPicture.asset(
                              AppIcons.editIcon,
                              width: 24.0,
                              height: 24.0,
                              colorFilter: const ColorFilter.mode(
                                AppColors.brandNeutral900,
                                BlendMode.srcIn,
                              ),
                            ),
                          )
                        ],
                      ),
                      const SizedBox(height: 24),
                      B1Medium(text: "Product summary"),
                      const SizedBox(height: 12),
                      const CustomInfoCard(
                        items: [
                          InfoItem(label: "Class type", value: "Class 3"),
                          InfoItem(label: "User type", value: "Organisation"),
                          InfoItem(
                              label: "Certificate type", value: "Signature"),
                          InfoItem(label: "Validity", value: "2 years"),
                        ],
                        iconAsset: "",
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          B3Medium(
                              text: 'Email ', color: AppColors.brandNeutral900),
                          const SizedBox(width: 6),
                          SvgPicture.asset(AppIcons.infoIcon,
                              width: 16, height: 16),
                        ],
                      ),
                      const SizedBox(height: 8),
                      EmailTextFieldWidget(
                        hintText: 'Enter email',
                        onTextChanged: viewModel.updateEmail,
                        initialText: state.email,
                      ),
                      const SizedBox(height: 20),
                      const Divider(color: Colors.grey, thickness: 0.5),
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
                                    'DSC address may be different from your billing address',
                                color: AppColors.brandNeutral900,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      CustomCheckbox(
                        onTap: viewModel.toggleDscAddressSameAsBilling,
                        isChecked: state.isDscAddressSameAsBilling,
                        text: 'DSC address is same as billing address',
                        size: 24,
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          B3Medium(
                              text: 'Address line 1*',
                              color: AppColors.brandNeutral900),
                          const SizedBox(width: 6),
                          SvgPicture.asset(AppIcons.infoIcon,
                              width: 16, height: 16),
                        ],
                      ),
                      const SizedBox(height: 8),
                      AlphaNumericTextfieldWidget(
                        hintText: 'Enter address line 1',
                        onTextChanged: viewModel.updateAddressLine1,
                        initialText: state.addressLine1,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          B3Medium(
                              text: 'Address line 2*',
                              color: AppColors.brandNeutral900),
                          const SizedBox(width: 6),
                          SvgPicture.asset(AppIcons.infoIcon,
                              width: 16, height: 16),
                        ],
                      ),
                      const SizedBox(height: 8),
                      AlphaNumericTextfieldWidget(
                        hintText: 'Enter address line 2',
                        onTextChanged: viewModel.updateAddressLine2,
                        initialText: state.addressLine2,
                      ),
                      const SizedBox(height: 16),
                      TextfieldDropdown(
                        label: 'Country*',
                        hintText: 'Select country',
                        selectedItem: state.selectedCountry,
                        items: const [
                          "India",
                          "United States",
                          "Canada",
                          "Australia",
                          "New Zealand",
                          "Singapore",
                          "Malaysia",
                          "Philippines",
                          "Thailand",
                        ],
                        onItemSelected: viewModel.updateCountry,
                        getDisplayText: (val) => val,
                      ),
                      const SizedBox(height: 24),
                      Row(
                        children: [
                          B3Medium(
                              text: 'Zip code*',
                              color: AppColors.brandNeutral900),
                          const SizedBox(width: 6),
                          SvgPicture.asset(AppIcons.infoIcon,
                              width: 16, height: 16),
                        ],
                      ),
                      const SizedBox(height: 8),
                      NumericTextfieldWidget(
                        hintText: 'Enter Zip code',
                        onTextChanged: viewModel.updateZipCode,
                        initialText: state.zipCode,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          B3Medium(
                              text: 'State*', color: AppColors.brandNeutral900),
                          const SizedBox(width: 6),
                          SvgPicture.asset(AppIcons.infoIcon,
                              width: 16, height: 16),
                        ],
                      ),
                      const SizedBox(height: 8),
                      AlphaNumericTextfieldWidget(
                        hintText: 'Enter state',
                        onTextChanged: viewModel.updateState,
                        initialText: state.state,
                      ),
                      const SizedBox(height: 16),
                      TextfieldDropdown(
                        label: 'District*',
                        hintText: 'Select district',
                        selectedItem: state.selectedDistrict,
                        items: const [
                          "Mumbai",
                          "Pune",
                          "Bangalore",
                          "Hyderabad",
                          "Chennai",
                          "Ahmedabad",
                          "Surat",
                          "Jaipur",
                          "Nagpur",
                        ],
                        onItemSelected: viewModel.updateDistrict,
                        getDisplayText: (val) => val,
                      ),
                      const SizedBox(height: 24),
                      B1Medium(text: "Price details"),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.accentIndigo200.withOpacity(0.4),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: AppColors.accentIndigo200,
                            width: 1.2,
                            style: BorderStyle.solid,
                          ),
                        ),
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CustomRadioGroupWidget<String>(
                                    title: 'Currency',
                                    isRequired: true,
                                    groupValue: state.selectedCurrency,
                                    onChanged: (val) {
                                      if (val != null) {
                                        viewModel.updateCurrency(val);
                                      }
                                    },
                                    infoIcon: SvgPicture.asset(
                                        AppIcons.infoIcon,
                                        width: 16,
                                        height: 16),
                                    options: const [
                                      RadioOption(value: 'USD', label: 'USD'),
                                      RadioOption(value: 'INR', label: 'INR'),
                                    ],
                                  ),
                                  const SizedBox(height: 21),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      B1Medium(
                                          text: 'Certificate cost',
                                          color: AppColors.brandNeutral900),
                                      B1Medium(
                                        text: state.selectedCurrency == 'INR'
                                            ? '₹126'
                                            : '\$2.50',
                                        color: AppColors.brandNeutral900,
                                      ),
                                    ],
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
            PaymentFooter<DscKycForeignOrganisationState>(
              provider: dscKycForeignOrganisationProvider,
              isFormValidCallback: (state) => state.isFormValid,
              onPaymentSuccess: () {
                context.push('/dsc-kyc-foreign-organisation-step');
                context.pop();
              },
            ),
          ],
        ),
      ),
    );
  }
}
