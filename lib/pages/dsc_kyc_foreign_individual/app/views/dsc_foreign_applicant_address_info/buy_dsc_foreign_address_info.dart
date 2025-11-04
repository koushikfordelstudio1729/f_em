import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/widgets/subscriber_agreement_content.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'buy_dsc_foreign_address_provider.dart';
import 'package:em_signer_flutter/commons/components/checkbox/app/views/custom_checkbox.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/email_textfield_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/widgets/address_crypto_token.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/widgets/address_header.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/widgets/address_price_card.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/widgets/address_product_summary.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/widgets/address_section.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/widgets/address_token_shipping.dart';

class BuyDscForeignAddressInfo extends ConsumerStatefulWidget {
  const BuyDscForeignAddressInfo({
    super.key,
  });

  @override
  ConsumerState<BuyDscForeignAddressInfo> createState() =>
      _BuyDscForeignAddressInfoState();
}

class _BuyDscForeignAddressInfoState
    extends ConsumerState<BuyDscForeignAddressInfo> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(buyDscForeignAddressProvider.notifier).init();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(buyDscForeignAddressProvider);
    final viewModel = ref.read(buyDscForeignAddressProvider.notifier);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: state.isLoading
            ? const Center(child: BackdropLoader())
            : Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 16, bottom: 16),
                    child: AddressHeader(
                      name: state.name,
                      mobileNumber: state.mobileNumber,
                      onBack: viewModel.onBack,
                      onEdit: viewModel.onMobileEdit,
                    ),
                  ),

                  // Scrollable body content
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AddressProductSummary(),
                          const SizedBox(height: 24),
                          B3Medium(
                            text: 'Email*',
                            color: AppColors.brandNeutral900,
                          ),
                          const SizedBox(height: 8),
                          EmailTextFieldWidget(
                            initialText: state.email,
                            hasClearTextButton: true,
                            onTextChanged: viewModel.updateEmail,
                          ),
                          const SizedBox(height: 5),
                          const Divider(color: AppColors.brandNeutral200),
                          const SizedBox(height: 12),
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
                            isChecked: state.isCheckboxChecked,
                            onTap: () => viewModel
                                .toggleCheckbox(!state.isCheckboxChecked),
                          ),
                          const SizedBox(height: 20),
                          AddressSection(
                            title: 'Billing',
                            addressType: AddressType.billing,
                            address: state.billingAddress,
                            onChanged: viewModel.updateBillingAddress,
                            countryOptions: viewModel.getCountryOptions(),
                            stateOptions: viewModel.getStateOptions(),
                            districtOptions: viewModel.getDistrictOptions(),
                          ),
                          const SizedBox(height: 24),
                          AddressTokenShipping(
                            shippingSelection: state.shippingSelection,
                            onShippingChanged: viewModel.updateShipping,
                          ),
                          if (state.shippingSelection == TokenShipping.enterNew)
                            const SizedBox(height: 24),
                          if (state.shippingSelection == TokenShipping.enterNew)
                            AddressSection(
                              title: 'Shipping',
                              addressType: AddressType.shipping,
                              address: state.shippingAddress,
                              onChanged: viewModel.updateShippingAddress,
                              countryOptions: viewModel.getCountryOptions(),
                              stateOptions: viewModel.getStateOptions(),
                              districtOptions: viewModel.getDistrictOptions(),
                            ),
                          const SizedBox(height: 24),
                          AddressCryptoToken(
                            cryptoSelection: state.cryptoSelection,
                            onCryptoChanged: viewModel.updateCrypto,
                          ),
                          const SizedBox(height: 12),
                          B1Medium(
                            text: 'Price details',
                            color: AppColors.brandNeutral900,
                          ),
                          const SizedBox(height: 12),
                          const AddressPriceCard(),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),

                  // Bottom payment footer
                  _buildPaymentFooter(context, ref),
                ],
              ),
      ),
    );
  }

  Widget _buildPaymentFooter(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(buyDscForeignAddressProvider.notifier);
    final state = ref.watch(buyDscForeignAddressProvider);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 5),
      child: Column(
        children: [
          B3Regular(
            text:
                'Once you pay for your certificate, you can continue to complete the enrolment process in the same session.',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 13),
          RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.brandNeutral600,
                fontFamily: 'DM Sans',
              ),
              children: [
                const TextSpan(text: 'Protected by reCAPTCHA and the Google '),
                TextSpan(
                  text: 'Privacy Policy',
                  style: const TextStyle(
                    color: AppColors.brandPrimary600,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = 
                      viewModel.onPrivacyPolicyTap,
                ),
                const TextSpan(text: ' and '),
                TextSpan(
                  text: 'Terms of Service',
                  style: const TextStyle(
                    color: AppColors.brandPrimary600,
                    decoration: TextDecoration.underline,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = viewModel.onTermsOfServiceTap,
                ),
                const TextSpan(text: ' apply'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'Proceed to pay',
              onPressed: viewModel.onProceedToPay,
              isEnabled: viewModel.isFormValid(),
              isLoading: state.isPaymentProcessing,
            ),
          ),
          const SizedBox(height: 12),
          const FooterWidget(),
        ],
      ),
    );
  }
}
