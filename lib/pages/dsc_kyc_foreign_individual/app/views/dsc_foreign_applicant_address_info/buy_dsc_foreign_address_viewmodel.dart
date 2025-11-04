import 'package:em_signer_flutter/commons/components/payment/payment_failed_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/payment/widget/payment_successfull_bottomsheet.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/domain/entities/info_card_group_entity.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/commons/components/payment/widget/buy_dsc_payment_custom_widget.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/providers/dsc_kyc_foreign_individual_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/domain/entities/address_entity.dart';
import 'buy_dsc_foreign_address_state.dart';

class BuyDscForeignAddressViewModel
    extends StateNotifier<BuyDscForeignAddressState> {
  final Ref ref;
  final NavigationService navigationService;
  BuyDscForeignAddressViewModel(this.ref, this.navigationService) : super(const BuyDscForeignAddressState());

  Future<void> init() async {
    state = state.copyWith(isLoading: true);

    await Future.delayed(const Duration(seconds: 2)); // simulate load

    state = state.copyWith(
      name: "Rajiv Kakati",
      email: "rajiv.k@emudhra.com",
      mobileNumber: '+1 312 555 0184',
      isLoading: false,
      certificateCostMap: {
        CurrencyOption.usd: 120,
        CurrencyOption.inr: 9999,
      },
      tokenCostMap: {
        CurrencyOption.usd: 75,
        CurrencyOption.inr: 5999,
      },
      courierCostMap: {
        CurrencyOption.usd: 84,
        CurrencyOption.inr: 1499,
      },
    );
    _recalculateTotal();
  }

  // -------------------------------------------------------------------------------------
  // For Payment Test (Simulate payment success)
  // -------------------------------------------------------------------------------------
  bool isPaymentSuccessful = false;
  final paymentInfo = const InfoCardGroupEntity(
    cardGroups: [
      [
        InfoItem(label: 'Order no', value: '3557016008'),
        InfoItem(label: 'Purchase ref no', value: '3557016008'),
      ],
      [
        InfoItem(label: 'Class type', value: 'Class 3'),
        InfoItem(label: 'User type', value: 'Organisation'),
        InfoItem(label: 'Certificate type', value: 'Signature'),
        InfoItem(label: 'Validity', value: '2 years'),
      ],
    ],
  );


  // Email / Mobile
  void updateEmail(String email) => state = state.copyWith(email: email);
  void updateMobile(String mobile) =>
      state = state.copyWith(mobileNumber: mobile);

  // Checkbox
  void toggleCheckbox(bool value) =>
      state = state.copyWith(isCheckboxChecked: value);

  // Dropdowns
  void updateShipping(TokenShipping shipping) =>
      state = state.copyWith(shippingSelection: shipping);
  void updateCrypto(CryptoTokenOption option) =>
      state = state.copyWith(cryptoSelection: option);

  // Currency
  void updateCurrency(CurrencyOption option) {
    state = state.copyWith(currencySelection: option);
    _recalculateTotal();
  }

  void _recalculateTotal() {
    final currency = state.currencySelection;
    final total = (state.certificateCostMap[currency] ?? 0) +
        (state.tokenCostMap[currency] ?? 0) +
        (state.courierCostMap[currency] ?? 0);
    state = state.copyWith(totalPrice: total);
  }

  // Address Setters
  void updateBillingAddress(AddressEntity address) =>
      state = state.copyWith(billingAddress: address);
  void updateShippingAddress(AddressEntity address) =>
      state = state.copyWith(shippingAddress: address);

  // Address Field Setters (Optional granularity)
  void updateBillingAddressField({
    String? line1,
    String? line2,
    String? country,
    String? zipCode,
    String? stateName,
    String? district,
  }) {
    state = state.copyWith(
      billingAddress: state.billingAddress.copyWith(
        addressLine1: line1,
        addressLine2: line2,
        country: country,
        zipCode: zipCode,
        state: stateName,
        district: district,
      ),
    );
  }

  void updateShippingAddressField({
    String? line1,
    String? line2,
    String? country,
    String? zipCode,
    String? stateName,
    String? district,
  }) {
    state = state.copyWith(
      shippingAddress: state.shippingAddress.copyWith(
        addressLine1: line1,
        addressLine2: line2,
        country: country,
        zipCode: zipCode,
        state: stateName,
        district: district,
      ),
    );
  }

  // Dropdown dynamic values
  List<String> getCountryOptions() => ['India', 'USA', 'Other'];
  List<String> getStateOptions() => ['Karnataka', 'Maharashtra', 'Tamil Nadu'];
  List<String> getDistrictOptions() => ['Bengaluru Urban', 'Chennai', 'Mumbai'];

  void onMobileEdit() {
    // @Todo: Implement mobile edit logic (New UI added)
  }

  void onBack() {
    final parentViewModel = ref.read(dscKycForeignIndividualProvider.notifier);
    parentViewModel.goToPreviousStep();
  }

  void onPrivacyPolicyTap() {

  }

  void onTermsOfServiceTap() {
  }

  void onProceedToPay() {
    final parentViewModel = ref.read(dscKycForeignIndividualProvider.notifier);

    // Calling usecase to make payment
    state = state.copyWith(isPaymentProcessing: true);

    Future.delayed(const Duration(seconds: 2), () {
      state = state.copyWith(isPaymentProcessing: false);
      // Navigate to success page or next step
       if (!isPaymentSuccessful) {
        isPaymentSuccessful = true; // For testing
        navigationService.openBottomSheet(PaymentFailedCustomBottomsheet(
            onRetry: 
            onProceedToPay,
            onTryLater: () => navigationService.goBack()));
      } else {
        navigationService.openBottomSheet(
          PaymentSuccessfullBottomsheet(
            title: 'Payment successful',
            customContent: DscPaymentInfoCardGroup(entity: paymentInfo),
            buttonLabel: 'Proceed to KYC',
            onButtonPressed: () {
              navigationService.goBack();
              parentViewModel.goToNextStep();
            },
          ),
        );
      }
    });
  }

  bool isFormValid() {
    final isValid = state.billingAddress.isComplete &&
        (state.shippingSelection == TokenShipping.enterNew ? state.shippingAddress.isComplete : true) &&
        state.email.isNotEmpty &&
        state.mobileNumber.isNotEmpty;

    return isValid;
  }
}
