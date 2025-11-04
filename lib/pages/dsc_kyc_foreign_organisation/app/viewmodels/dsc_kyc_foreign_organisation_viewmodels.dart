import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/viewmodels/dsc_kyc_foreign_organisation_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DscKycForeignOrganisationViewmodels
    extends StateNotifier<DscKycForeignOrganisationState> {
  DscKycForeignOrganisationViewmodels()
      : super(DscKycForeignOrganisationState.initial());

  void updateEmail(String email) {
    state = state.copyWith(
      email: email,
    );
  }

  void updateAddressLine1(String address) {
    state = state.copyWith(
      addressLine1: address,
    );
  }

  void updateAddressLine2(String address) {
    state = state.copyWith(
      addressLine2: address,
    );
  }

  void updateCountry(String country) {
    state = state.copyWith(selectedCountry: country);
  }

  void updateZipCode(String zipCode) {
    state = state.copyWith(
      zipCode: zipCode,
    );
  }

  void updateState(String stateValue) {
    state = state.copyWith(
      state: stateValue,
    );
  }

  void updateDistrict(String district) {
    state = state.copyWith(selectedDistrict: district);
  }

  void toggleDscAddressSameAsBilling() {
    state = state.copyWith(
      isDscAddressSameAsBilling: !state.isDscAddressSameAsBilling,
    );

    if (state.isDscAddressSameAsBilling) {
      _populateFromBillingAddress();
    }
  }

  void _populateFromBillingAddress() {
    state = state.copyWith(
      addressLine1: '',
      addressLine2: '',
      zipCode: '',
      state: '',
    );
  }

  void updateCurrency(String currency) {
    state = state.copyWith(selectedCurrency: currency);
  }

  void updatePhoneNumber(String phoneNumber) {
    state = state.copyWith(phoneNumber: phoneNumber);
  }

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  Future<void> submitForm() async {
    if (!state.isFormValid) return;

    setLoading(true);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Handle successful submission
      // Navigate to next screen or show success message
    } catch (error) {
      // Handle error
      print('Error submitting form: $error');
    } finally {
      setLoading(false);
    }
  }

  void goToNextStep() {
    if (state.currentStep >= state.totalSteps) {
      return;
    }

    final newState = state.copyWith(
      currentStep: state.currentStep + 1,
    );
    state = newState;
  }

  // Reset form
  void resetForm() {
    state = DscKycForeignOrganisationState.initial();
  }

  void resetToStepOne() {
    state = state.copyWith(
      currentStep: state.currentStep > 1 ? state.currentStep - 1 : 1,
    );
  }
}
