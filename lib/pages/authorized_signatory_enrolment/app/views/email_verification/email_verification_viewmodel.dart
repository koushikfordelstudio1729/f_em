import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/email_verification/email_verification_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EmailVerificationViewmodel extends StateNotifier<EmailVerificationState> {
  EmailVerificationViewmodel() : super(EmailVerificationState.initial());

  void setEmail(String email) {
    final isValid = _isValidEmail(email);
    state = state.copyWith(email: email, isEmailValid: isValid);
  }

  bool _isValidEmail(String email) {
    bool isValid = email.isNotEmpty && EmailValidator.isValid(email);

    return isValid;
  }

  void getOtp() {
    state = state.copyWith(
      showOtp: true,
      buttonText: 'Resend OTP',
    );
  }

  void goBackToEmailInput() {
    state = state.copyWith(
      showOtp: false,
      buttonText: 'Get OTP',
    );
  }

  // Method to check OTP fields
  void updateOtpControllers(List<TextEditingController> controllers) {
    bool isOtpFilled = controllers.every(
        (controller) => controller.text.isNotEmpty); // Check if OTP is filled
    state =
        state.copyWith(otpControllers: controllers, isOtpFilled: isOtpFilled);
  }
}
