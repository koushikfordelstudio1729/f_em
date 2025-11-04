import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step3/authorized_signatory_enrolment_step3_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AuthorizedSignatoryEnrolmentStep3Viewmodel
    extends StateNotifier<AuthorizedSignatoryEnrolmentStep3State> {
  AuthorizedSignatoryEnrolmentStep3Viewmodel()
      : super(AuthorizedSignatoryEnrolmentStep3State.initial());

  void setLoading(bool isLoading) {
    state = state.copyWith(isLoading: isLoading);
  }

  void updateMobileNumber(String val) {
    state = state.copyWith(mobileNumber: val);
    _validateForm();
  }

  void updateEmailAddress(String val) {
    state = state.copyWith(emailAddress: val);
    _validateForm();
  }

  void reset() {
    state = AuthorizedSignatoryEnrolmentStep3State.initial();
  }

  void _validateForm() {
    // Validate individual fields
    final isMobileValid =
        state.mobileNumber == null || state.mobileNumber!.isEmpty
            ? false
            : MobileValidator.isValid(state.mobileNumber!);

    final isEmailValid =
        state.emailAddress == null || state.emailAddress!.isEmpty
            ? false
            : EmailValidator.isValid(state.emailAddress!);

    // Check if all fields are filled and valid
    final allFieldsFilled = [
      state.mobileNumber,
      state.emailAddress,
    ].every((f) => f != null && f.trim().isNotEmpty);

    // Form is valid only when all fields are filled and valid
    final isFormValid = allFieldsFilled && isMobileValid && isEmailValid;

    // Update the state with the new validation result
    state = state.copyWith(isFormValid: isFormValid);
  }
}
