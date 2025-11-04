import 'package:em_signer_flutter/commons/components/kyc_mode_form/kyc_mode_form_provider.dart';
import 'package:em_signer_flutter/commons/components/payment/payment_failed_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/payment/widget/payment_successfull_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/domain/entities/info_card_group_entity.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/providers/buy_renew_dsc_provider.dart';
import 'package:em_signer_flutter/commons/components/payment/widget/buy_dsc_payment_custom_widget.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'renew_dsc_address_state.dart';

class RenewDscAddressViewModel extends StateNotifier<RenewDscAddressState> {
  final NavigationService navigationService;
  Ref ref;

  RenewDscAddressViewModel(this.navigationService, this.ref)
      : super(const RenewDscAddressState());

  // For Payment Test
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

  // Options
  List<String> get countryOptions => ['India', 'USA', 'Other'];

  List<String> get stateOptions => ['Karnataka', 'Maharashtra', 'Tamil Nadu'];

  List<String> get districtOptions => [
        'Bengaluru Urban',
        'Mumbai',
        'Chennai',
        'Pune',
        'Coimbatore',
      ];

  // State management
  void updateEmail(String value) {
    state = state.copyWith(email: value);
  }

  void toggleSameAsBilling() =>
      state = state.copyWith(isSameAsBilling: !state.isSameAsBilling);

  void updateAddressLine1(String value) {
    state = state.copyWith(addressLine1: value);
  }

  void updateAddressLine2(String value) =>
      state = state.copyWith(addressLine2: value);

  void updateCountry(String value) {
    state = state.copyWith(country: value);
  }

  void updateZipCode(String value) {
    state = state.copyWith(zipCode: value);
  }

  void updateState(String value) {
    state = state.copyWith(state: value);
  }

  void updateDistrict(String value) {
    state = state.copyWith(district: value);
  }

  // Form validation
  bool get validateForm {
    return EmailValidator.isValid(state.email) &&
        state.addressLine1.isNotEmpty &&
        state.country.isNotEmpty &&
        state.zipCode.length == 6 &&
        state.state.isNotEmpty &&
        state.district.isNotEmpty;
  }

  // Proceed to payment
  void handleProceedToPayment() {
    state = state.copyWith(isLoading: true);

    // Simulate API call
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isLoading: false);
    });

    if (!isPaymentSuccessful) {
      isPaymentSuccessful = true; // For testing
      navigationService.openBottomSheet(PaymentFailedCustomBottomsheet(
          onRetry: handleProceedToPayment,
          onTryLater: () => navigationService.navigateTo('/')));
    } else {
      navigationService.openBottomSheet(
        PaymentSuccessfullBottomsheet(
          imageAsset: AppImages.iconParkSuccess,
          title: 'Payment successful',
          customContent: DscPaymentInfoCardGroup(entity: paymentInfo),
          buttonLabel: 'Continue with KYC',
          onButtonPressed: handleContinueWithKyc,
        ),
      );
    }
  }

  void handleContinueWithKyc() {
    final kycModeFormViewModel = ref.read(kycModeFormProvider.notifier);
    final parentViewModel = ref.read(buyRenewDscProvider.notifier);
    final parentState = ref.watch(buyRenewDscProvider);

    kycModeFormViewModel.setKycData(
        mobileNumber: parentState.mobile,
        email: state.email,
        onEdit: parentViewModel.handleMobileNumberEdit);
    navigationService.navigateTo('/kyc-mode-form-page');
  }
}
