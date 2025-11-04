import 'package:em_signer_flutter/commons/components/textfield/utilities/pan_validator.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/viewmodels/authorized_signatory_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthorizedSignatoryViewmodel
    extends StateNotifier<AuthorizedSignatoryState> {
  AuthorizedSignatoryViewmodel() : super(AuthorizedSignatoryState.initial());

  Future<void> fetchOrganizationDetails() async {
    state = state.copyWith(isLoading: true);
    try {} catch (_) {
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void toggleCheckbox() {
    final newState = state.copyWith(isChecked: !state.isChecked);
    _validateForm(newState);
  }

  void updateField({
    String? gstin,
    String? organizationType,
    String? legalName,
    String? pan,
  }) {
    final newState = state.copyWith(
      gstin: gstin ?? state.gstin,
      organizationType: organizationType ?? state.organizationType,
      legalName: legalName ?? state.legalName,
      pan: pan ?? state.pan,
    );
    _validateForm(newState);
  }

  void updateAddressField({
    String? addressLine1,
    String? addressLine2,
    String? addressPostalCode,
    String? addressState,
    String? addressCity,
    String? addressCountry,
    String? incorporationDate,
  }) {
    final newState = state.copyWith(
      addressLine1: addressLine1 ?? state.addressLine1,
      addressLine2: addressLine2 ?? state.addressLine2,
      addressPostalCode: addressPostalCode ?? state.addressPostalCode,
      addressState: addressState ?? state.addressState,
      addressCity: addressCity ?? state.addressCity,
      addressCountry: addressCountry ?? state.addressCountry,
      incorporationDate: incorporationDate ?? state.incorporationDate,
    );
    _validateForm(newState);
  }

  void _validateForm(AuthorizedSignatoryState newState) {
    final isGstinProvided = newState.gstin?.isNotEmpty ?? false;
    final isInitialFormValid = isGstinProvided || newState.isChecked;

    // PAN Validation
    final isPanValid = newState.pan == null || newState.pan!.isEmpty
        ? false
        : PanValidator.isValid(newState.pan!);

    final isAdditionalValid = newState.showAdditionalOrganisationFields
        ? [
              newState.organizationType,
              newState.legalName,
            ].every((field) => field != null && field.trim().isNotEmpty) &&
            isPanValid
        : true;

    // Updated: Always check address fields when additional organization fields are shown
    final isAddressValid = newState.showAdditionalOrganisationFields
        ? [
            newState.addressLine1,
            newState.addressLine2,
            newState.addressPostalCode,
            newState.addressState,
            newState.addressCity,
            newState.addressCountry,
            newState.incorporationDate,
          ].every((field) => field != null && field.trim().isNotEmpty)
        : true;

    final isFormValid =
        isInitialFormValid && isAdditionalValid && isAddressValid;
    state = newState.copyWith(isFormValid: isFormValid);
  }

  void goToNextStep() {
    if (state.currentStep >= state.totalSteps) {
      return;
    }

    final newState = state.copyWith(
      currentStep: state.currentStep + 1,
    );
    state = newState;
    _validateForm(state);
  }

  void showAdditionalFormFields() {
    final newState = state.copyWith(
      showAdditionalOrganisationFields: true,
      organizationType: null,
      legalName: null,
      pan: null,
      postalCode: null,
    );
    _validateForm(newState);
  }

  // Removed showAddressDetails() since address form is always shown with additional org fields

  void resetToStepOne() {
    final resetState = state.copyWith(
      showAdditionalOrganisationFields: false,
      organizationType: null,
      legalName: null,
      pan: null,
      postalCode: null,
      currentStep: state.currentStep > 1 ? state.currentStep - 1 : 1,
    );
    _validateForm(resetState);
  }
}
