import 'package:em_signer_flutter/commons/components/textfield/utilities/pan_validator.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/viewmodels/organization_details_state.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_upload_file_step3/dsc_for_organisation_upload_file_step3_di.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/domain/usecases/get_organization_details_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OrganizationDetailsViewModel
    extends StateNotifier<OrganizationDetailsState> {
  final GetOrganizationDetailsUseCase _getDetailsUseCase;

  OrganizationDetailsViewModel(this._getDetailsUseCase)
      : super(OrganizationDetailsState.initial());

  Future<void> fetchOrganizationDetails() async {
    state = state.copyWith(isLoading: true);
    try {
      await _getDetailsUseCase();
    } catch (_) {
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
    String? postalCode,
  }) {
    final newState = state.copyWith(
      gstin: gstin ?? state.gstin,
      organizationType: organizationType ?? state.organizationType,
      legalName: legalName ?? state.legalName,
      pan: pan ?? state.pan,
      postalCode: postalCode ?? state.postalCode,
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

  void _validateForm(OrganizationDetailsState newState) {
    final isGstinProvided = newState.gstin?.isNotEmpty ?? false;
    final isInitialFormValid = isGstinProvided || newState.isChecked;

    final isPanValid = newState.pan == null || newState.pan!.isEmpty
        ? false
        : PanValidator.isValid(newState.pan!);

    final isAdditionalValid = newState.showAdditionalOrganisationFields
        ? [
              newState.organizationType,
              newState.legalName,
              newState.postalCode,
            ].every((field) => field != null && field.trim().isNotEmpty) &&
            isPanValid
        : true;

    final isAddressValid = newState.showAddressField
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

  void showAddressDetails() {
    final newState = state.copyWith(showAddressField: true);
    _validateForm(newState);
  }

  void resetToStepOne() {
    final resetState = state.copyWith(
      showAdditionalOrganisationFields: false,
      organizationType: null,
      legalName: null,
      pan: null,
      postalCode: null,
      showAddressField: false,
      currentStep: state.currentStep > 1 ? state.currentStep - 1 : 1,
    );
    _validateForm(resetState);
  }

  void updateFormValidity(WidgetRef ref) {
    if (state.currentStep == 3) {
      final step3ViewModel =
          ref.read(organizationDetailsStep3Provider.notifier);
      final isValid = step3ViewModel.isAllDataFilled(ref); 
      state = state.copyWith(isFormValid: isValid);
    }
  }
}
