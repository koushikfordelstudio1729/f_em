import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/bulk_dsc_request_page/app/viewmodels/bulk_dsc_request_state.dart';
import 'package:em_signer_flutter/pages/bulk_dsc_request_page/app/views/widgets/bulk_dsc_success_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BulkDscRequestViewmodel extends StateNotifier<BulkDscRequestState> {

  BulkDscRequestViewmodel()
      : super(const BulkDscRequestState());

  // Static values exposed here
  List<String> get countryOptions => ['India'];
  List<String> get quantityOptions => ['1', '2 - 5', '6 - 10', '10+'];

  void updateName(String name) {
    state = state.copyWith(name: name);
    validateForm();
  }

  void updateCompany(String company) {
    state = state.copyWith(company: company);
    validateForm();
  }

  void updateCountry(String? country) {
    state = state.copyWith(country: country);
    validateForm();
  }

  void updateQuantity(String? quantity) {
    state = state.copyWith(quantity: quantity);
    validateForm();
  }

  void updateMobile(String mobile) {
    state = state.copyWith(mobile: mobile);
    validateForm();
  }

  void updateEmail(String email) {
    state = state.copyWith(email: email);
    validateForm();
  }

  void updateComments(String comments) {
    state = state.copyWith(comments: comments);
    validateForm();
  }

  void validateForm() {
    final valid = state.name.isNotEmpty &&
        state.company.isNotEmpty &&
        state.country != null &&
        state.quantity != null &&
        MobileValidator.isValid(state.mobile) &&
        EmailValidator.isValid(state.email);

    state = state.copyWith(isFormValid: valid);
  }

  void submit(BuildContext context) async {
    if (state.isSubmitting) return;

    try {
      state = state.copyWith(isSubmitting: true);

      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Call the usecase to submit the bulk DSC request
      // await _submitBulkDscRequestUsecase.call(state);

      state = state.copyWith(isSubmitting: false);

      openCustomBottomSheet(
        context: context,
        enableTapToClose: false,
        child: const BulkDscSuccessBottomsheet(),
      );
    } catch (e) {
      state = state.copyWith(isSubmitting: false);

      ScaffoldMessenger.of(context).showSnackBar(
        const ErrorSnackbarWidget(
                message: 'An error occurred. Please try again.')
            .createSnackBar(),
      );
    }
  }

  bool get isFormValid {
    return state.name.isNotEmpty &&
        state.company.isNotEmpty &&
        state.country != null &&
        state.quantity != null &&
        MobileValidator.isValid(state.mobile) &&
        EmailValidator.isValid(state.email);
  }
}
