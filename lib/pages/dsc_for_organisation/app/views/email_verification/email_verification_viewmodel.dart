import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/email_verification/email_verification_state.dart';

class EmailVerificationViewmodel extends StateNotifier<EmailVerificationState> {
  EmailVerificationViewmodel() : super(EmailVerificationState.initial());

  void setEmail(String email) {
    final isValid = _isValidEmail(email); 
    state = state.copyWith(email: email, isEmailValid: isValid);
  }

  bool _isValidEmail(String email) {
    return email.isNotEmpty && EmailValidator.isValid(email);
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

  void updateOtpControllers(List<TextEditingController> controllers) {
    bool isOtpFilled = controllers.every(
        (controller) => controller.text.isNotEmpty); 
    state =
        state.copyWith(otpControllers: controllers, isOtpFilled: isOtpFilled);
  }
}
