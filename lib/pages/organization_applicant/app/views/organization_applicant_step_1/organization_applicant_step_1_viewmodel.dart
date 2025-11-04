import 'dart:async';

import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/providers/organization_applicant_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'organization_applicant_step_1_state.dart';

class OrganizationApplicantStepOneViewModel
    extends StateNotifier<OrganizationApplicantStepOneState> {
  Timer? _timer;
  Ref ref;

  OrganizationApplicantStepOneViewModel(this.ref)
      : super(const OrganizationApplicantStepOneState());

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void updateMobile(String value) {
    state = state.copyWith(mobileNumber: value.trim());
  }

  void updateOtp(String otp) {
    state = state.copyWith(otp: otp, otpError: '');
  }

  void toggleIsMobileField() {
    state = state.copyWith(isMobileField: !state.isMobileField, otp: '');

    // Start timer when switching to OTP field
    if (!state.isMobileField) {
      _startTimer();
    }
  }

  void _startTimer() {
    _timer?.cancel();
    state = state.copyWith(timerSeconds: 30, isTimerRunning: true);

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.timerSeconds > 0) {
        state = state.copyWith(timerSeconds: state.timerSeconds - 1);
      } else {
        state = state.copyWith(isTimerRunning: false);
        timer.cancel();
      }
    });
  }

  void resendOtp() {
    if (!state.isTimerRunning) {
      // Add your OTP resend logic here
      _startTimer();
    }
  }

  bool _isMobileValid() {
    return MobileValidator.isValid(state.mobileNumber);
  }

  void getOtp() {
    // Add your OTP retrieval logic here
    state = state.copyWith(isLoading: true);
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isLoading: false);
      toggleIsMobileField();
    });
  }

  void submit() {
    state = state.copyWith(isLoading: true);
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isLoading: false);
      if (state.otp == '1234') {
        ref.read(organizationApplicantProvider.notifier).goToNextStep();
      } else {
        state = state.copyWith(otpError: 'Please enter the correct OTP');
      }
    });
  }

  bool isFormValid() {
    return state.isMobileField ? _isMobileValid() : state.otp.length == 4;
  }

  @override
  void reset() {
    state = const OrganizationApplicantStepOneState();
  }
}
