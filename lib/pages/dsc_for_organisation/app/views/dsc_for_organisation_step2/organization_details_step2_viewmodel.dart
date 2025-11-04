import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/pan_validator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'organization_details_step2_state.dart';

class OrganizationDetailsStep2ViewModel
    extends StateNotifier<OrganizationDetailsStep2State> {
  OrganizationDetailsStep2ViewModel()
      : super(OrganizationDetailsStep2State.initial());

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  void updateFullName(String val) {
    state = state.copyWith(fullName: val);
    _validateForm();
  }

  void updateEmployeeId(String val) {
    state = state.copyWith(employeeId: val);
    _validateForm();
  }

  void updateOrganizationUnit(String val) {
    state = state.copyWith(organizationUnit: val);
    _validateForm();
  }

  void updateMobileNumber(String val) {
    state = state.copyWith(mobileNumber: val);
    _validateForm();
  }

  void updateEmailAddress(String val) {
    state = state.copyWith(emailAddress: val);
    _validateForm();
  }

  void updateDateOfBirth(String val) {
    state = state.copyWith(dateOfBirth: val);
    _validateForm();
  }

  void updateGender(String? val) {
    state = state.copyWith(gender: val);
    _validateForm();
  }

  void updatePan(String val) {
    state = state.copyWith(pan: val);
    _validateForm();
  }

  void goToNextStep() {
    state = state.copyWith(currentStep: state.currentStep + 1);
  }

  void reset() {
    state = OrganizationDetailsStep2State.initial();
  }

  void showAdditionalFields() {
    state = state.copyWith(showAdditionalFields: true);
    _validateForm();
  }

  void _validateForm() {
    bool isFormValid;
    final isPanValid = state.pan == null || state.pan!.isEmpty
        ? false
        : PanValidator.isValid(state.pan!);
    final isMobileValid =
        state.mobileNumber == null || state.mobileNumber!.isEmpty
            ? false
            : MobileValidator.isValid(state.mobileNumber!);

    final isEmailValid =
        state.emailAddress == null || state.emailAddress!.isEmpty
            ? false
            : EmailValidator.isValid(state.emailAddress!);
    if (state.showAdditionalFields) {
      final allFilled = [
            state.fullName,
            state.employeeId,
            state.organizationUnit,
            state.mobileNumber,
            state.emailAddress,
            state.dateOfBirth,
            state.gender,
            state.pan,
          ].every((f) => f != null && f.trim().isNotEmpty) &&
          isPanValid &&
          isMobileValid &&
          isEmailValid;

      isFormValid = allFilled;
    } else {

      final panOk = state.pan?.trim().isNotEmpty ?? false;
      isFormValid = panOk && isPanValid;
    }

    state = state.copyWith(isFormValid: isFormValid);
  }
}
