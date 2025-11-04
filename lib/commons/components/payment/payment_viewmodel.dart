import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/pan_validator.dart';
import 'package:em_signer_flutter/commons/components/payment/payment_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PaymentViewmodel extends StateNotifier<PaymentState> {
  PaymentViewmodel() : super(PaymentState.initial());

  void updateMobileNumber(String number) {
    state = state.copyWith(mobileNumber: number);
    validateForm();
  }

  void updateEmail(String email) {
    state = state.copyWith(email: email);
    validateForm();
  }

  void updateOrganisationPan(String pan) {
    state = state.copyWith(organisationPan: pan);
    validateForm();
  }

  void updateAddressLine1(String address) {
    state = state.copyWith(addressLine1: address);
    validateForm();
  }

  void updateAddressLine2(String address) {
    state = state.copyWith(addressLine2: address);
    validateForm();
  }

  void updatePostalCode(String postalCode) {
    state = state.copyWith(postalCode: postalCode);
    validateForm();
  }

  void updateState(String state) {
    this.state = this.state.copyWith(state: state);
    validateForm();
  }

  void updateCity(String city) {
    state = state.copyWith(city: city);
    validateForm();
  }

  void updateCountry(String country) {
    state = state.copyWith(country: country);
    validateForm();
  }

  void toggleDscAddressSameAsBilling(bool isChecked) {
    state = state.copyWith(isDscAddressSameAsBilling: isChecked);
    validateForm();
  }

  // Validation logic
  void validateForm() {
    final isEmailValid = EmailValidator.isValid(state.email);
    final isMobileValid = MobileValidator.isValid(state.mobileNumber);
    final isPanValid = PanValidator.isValid(state.organisationPan);
    bool isValid = state.addressLine1.isNotEmpty &&
        state.addressLine2.isNotEmpty &&
        state.postalCode.isNotEmpty &&
        state.state.isNotEmpty &&
        state.city.isNotEmpty &&
        state.country.isNotEmpty &&
        isEmailValid &&
        isMobileValid &&
        isPanValid;

    state = state.copyWith(isFormValid: isValid);
  }
}
