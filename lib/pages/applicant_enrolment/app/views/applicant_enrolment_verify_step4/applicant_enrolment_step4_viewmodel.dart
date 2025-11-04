import 'dart:async';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/providers/applicant_enrolment_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'applicant_enrolment_step4_state.dart';

class ApplicantEnrolmentStep4ViewModel
    extends StateNotifier<ApplicantEnrolmentStep4State> {
  final NavigationService _navigationService;
  final Ref ref;
  ApplicantEnrolmentStep4ViewModel(
    this._navigationService,
    this.ref,
  )
      : super(ApplicantEnrolmentStep4State.initial());

  Timer? _timer;

  void setEmail(String email) {
    state = state.copyWith(email: email);
  }

  void setOtp(String otp) {
    state = state.copyWith(otp: otp);
  }

  void showOtpSection() {
    state = state.copyWith(showOtp: true);
    _startTimer();
  }

  void goBackToEmailInput() {
    _timer?.cancel();
    state = state.copyWith(
        showOtp: false, otp: '', secondsRemaining: 30, isOtpExpired: false);
  }

  void resendOtp() {
    state = state.copyWith(otp: '', secondsRemaining: 30, isOtpExpired: false);
    _startTimer();
  }

// @Todo: Implement OTP error handling ui
  void verifyOtp() {
    state = state.copyWith(isVerifying: true);
    if (state.otp == '1234') {
      // Simulate a successful verification
      Future.delayed(const Duration(seconds: 2), () {
        state = state.copyWith(isVerifying: false);
            final parentViewModel =
        ref.read(applicantEnrolmentProvider.notifier);
     parentViewModel.goToNextStep();
      });
    } else {
      // Simulate a failed verification
      Future.delayed(const Duration(seconds: 2), () {
        state = state.copyWith(isVerifying: false);
        // Show error message (not implemented here)
      });
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final current = state.secondsRemaining;
      if (current <= 1) {
        state = state.copyWith(isOtpExpired: true);
        _timer?.cancel();
      } else {
        state = state.copyWith(secondsRemaining: current - 1);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  bool isEmailValid(String email) {
    return EmailValidator.validate(email).isEmpty;
  }
}
