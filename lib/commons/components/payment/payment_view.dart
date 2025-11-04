import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/alpha_numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/mobile_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/numeric_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/pan_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield_dropdown/app/views/textfield_dropdown.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/commons/components/payment/payment_di.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentView extends ConsumerWidget {
  const PaymentView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final signatoryState = ref.watch(paymentProvider);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B1Medium(text: "Hi Rajiv,"),
          const SizedBox(height: 4),
          B3Medium(text: "Welcome to our easy way of purchasing DSC"),
          const SizedBox(height: 24),
          Row(
            children: [
              B3Medium(text: 'Mobile number', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          MobileTextFieldWidget(
            hintText: 'Enter mobile number',
            onTextChanged: (val) {
              ref
                  .read(paymentProvider.notifier)
                  .updateMobileNumber(val);
            },
            initialText: signatoryState.mobileNumber,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              B3Medium(text: 'Email ', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          EmailTextFieldWidget(
            hintText: 'Enter email ',
            onTextChanged: (val) {
              ref
                  .read(paymentProvider.notifier)
                  .updateEmail(val);
            },
            initialText: signatoryState.email,
          ),
          const SizedBox(height: 20),
          B3Medium(text: 'Organisation PAN*', color: AppColors.brandNeutral900),
          const SizedBox(height: 8),
          PanTextFieldWidget(
            hintText: 'Enter PAN',
            onTextChanged: (val) {
              ref
                  .read(paymentProvider.notifier)
                  .updateOrganisationPan(val);
            },
            initialText: signatoryState.organisationPan,
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.grey, thickness: 0.5),
          const SizedBox(height: 16),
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
          const SizedBox(height: 16),
          CustomCheckbox(
            onTap: () {
              ref
                  .read(paymentProvider.notifier)
                  .toggleDscAddressSameAsBilling(
                      !signatoryState.isDscAddressSameAsBilling);
            },
            isChecked: signatoryState.isDscAddressSameAsBilling,
            text: 'DSC address is same as billing address',
            size: 24,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              B3Medium(
                  text: 'Address line 1*', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          AlphaNumericTextfieldWidget(
            hintText: 'Enter address line 1',
            onTextChanged: (val) {
              ref
                  .read(paymentProvider.notifier)
                  .updateAddressLine1(val);
            },
            initialText: signatoryState.addressLine1,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              B3Medium(
                  text: 'Address line 2*', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          AlphaNumericTextfieldWidget(
            hintText: 'Enter address line 2',
            onTextChanged: (val) {
              ref
                  .read(paymentProvider.notifier)
                  .updateAddressLine2(val);
            },
            initialText: signatoryState.addressLine2,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              B3Medium(text: 'Postal code*', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          NumericTextfieldWidget(
            hintText: ' Enter postal code',
            onTextChanged: (val) {
              ref
                  .read(paymentProvider.notifier)
                  .updatePostalCode(val);
            },
            initialText: signatoryState.postalCode,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              B3Medium(text: 'State*', color: AppColors.brandNeutral900),
              const SizedBox(width: 6),
              SvgPicture.asset(AppIcons.infoIcon, width: 16, height: 16),
            ],
          ),
          const SizedBox(height: 8),
          AlphaNumericTextfieldWidget(
            hintText: ' Enter state',
            onTextChanged: (val) {
              ref
                  .read(paymentProvider.notifier)
                  .updateState(val);
            },
            initialText: signatoryState.state,
          ),
          const SizedBox(height: 16),
          TextfieldDropdown(
            label: 'City*',
            hintText: 'Select city',
            selectedItem: signatoryState.city,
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
            onItemSelected: (val) {
              ref
                  .read(paymentProvider.notifier)
                  .updateCity(val as String);
            },
            getDisplayText: (val) => (val  as String),
          ),
          const SizedBox(height: 16),
          TextfieldDropdown(
            label: 'Country*',
            hintText: 'Select country',
            selectedItem: signatoryState.country,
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
            onItemSelected: (val) {
              ref
                  .read(paymentProvider.notifier)
                  .updateCountry(val as String);
            },
            getDisplayText: (val) => (val  as String),
          ),
          const SizedBox(height: 24),
          const CustomInfoCard(
            items: [
              InfoItem(label: "Class type", value: "Class 3"),
              InfoItem(label: "User type", value: "Organisation"),
              InfoItem(label: "Certificate type", value: "Signature"),
              InfoItem(label: "Validity", value: "2 years"),
            ],
            iconAsset: "",
          ),
          const SizedBox(height: 24),
          B1Medium(text: "Product summary"),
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
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Total price',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.brandNeutral600,
                            ),
                          ),
                          Text(
                            '₹1500',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.brandNeutral600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 2),
                      B4Medium(
                        text: "*Taxes extra",
                      )
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
