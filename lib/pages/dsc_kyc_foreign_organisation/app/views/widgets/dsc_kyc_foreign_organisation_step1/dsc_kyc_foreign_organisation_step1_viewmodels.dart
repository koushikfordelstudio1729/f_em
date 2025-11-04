import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/pan_validator.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step1/dsc_kyc_foreign_organisation_step1_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DscKycForeignOrganisationStep1Viewmodels
    extends StateNotifier<DscKycForeignOrganisationStep1State> {
  DscKycForeignOrganisationStep1Viewmodels()
      : super(DscKycForeignOrganisationStep1State.initial());

  void updateMobileNumber(String mobileNumber) {
    state = state.copyWith(mobileNumber: mobileNumber);
  }

  void updateOrganisationName(String organisationName) {
    state = state.copyWith(organisationName: organisationName);
  }

  void showForm() {
    state = state.copyWith(showForm: true);
  }

  void hideForm() {
    state = state.copyWith(showForm: false);
  }

  void updateFullName(String fullName) {
    state = state.copyWith(fullName: fullName);
  }

  void updateEmail(String email) {
    state = state.copyWith(email: email);
  }

  void updateOrganisationUnit(String organisationUnit) {
    state = state.copyWith(organisationUnit: organisationUnit);
  }

  void updatePan(String pan) {
    state = state.copyWith(pan: pan);
  }

  void updateDateOfBirth(String dateOfBirth) {
    state = state.copyWith(dateOfBirth: dateOfBirth);
  }

  void updateGender(String gender) {
    state = state.copyWith(gender: gender);
  }

  void updateAddressLine1(String addressLine1) {
    state = state.copyWith(addressLine1: addressLine1);
  }

  void updateAddressLine2(String addressLine2) {
    state = state.copyWith(addressLine2: addressLine2);
  }

  void updateCountry(String country) {
    state = state.copyWith(country: country);
  }

  void updateZipCode(String zipCode) {
    state = state.copyWith(zipCode: zipCode);
  }

  void updateState(String stateValue) {
    state = state.copyWith(state: stateValue);
  }

  void updateDistrict(String district) {
    state = state.copyWith(district: district);
  }

  bool get isInitialFormValid {
    return _isMobileNumberValid() && _isOrganisationNameValid();
  }

  bool get isCompleteFormValid {
    if (!state.showForm) {
      return isInitialFormValid;
    }

    return isInitialFormValid &&
        _isFullNameValid() &&
        _isEmailValid() &&
        _isPanValid() &&
        _isOrganisationUnitValid() &&
        _isDateOfBirthValid() &&
        _isAddressLine1Valid() &&
        _isAddressLine2Valid() &&
        _isZipCodeValid();
  }


  bool _isOrganisationNameValid() {
    return state.organisationName.trim().isNotEmpty;
  }

  bool _isFullNameValid() {
    return state.fullName.trim().isNotEmpty;
  }

  bool _isMobileNumberValid() {
    final mobile = state.mobileNumber.trim();
    return mobile.isNotEmpty && MobileValidator.isValid(mobile);
  }

  bool _isEmailValid() {
    final email = state.email.trim();
    return email.isNotEmpty && EmailValidator.isValid(email);
  }

  bool _isPanValid() {
    final pan = state.pan.trim();
    return pan.isNotEmpty && PanValidator.isValid(pan);
  }

  bool _isOrganisationUnitValid() {
    return state.organisationUnit.trim().isNotEmpty;
  }

  bool _isDateOfBirthValid() {
    return state.dateOfBirth.trim().isNotEmpty;
  }

  bool _isAddressLine1Valid() {
    return state.addressLine1.trim().isNotEmpty;
  }

  bool _isAddressLine2Valid() {
    return state.addressLine2.trim().isNotEmpty;
  }

  bool _isZipCodeValid() {
    return state.zipCode.trim().isNotEmpty;
  }

  bool get isMobileNumberValid => _isMobileNumberValid();
  bool get isOrganisationNameValid => _isOrganisationNameValid();
  bool get isFormValid => isCompleteFormValid;
}
