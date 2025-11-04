import 'dart:async';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/providers/aadhaar_otp_kyc_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'aadhaar_otp_verification_state.dart';

class AadhaarOtpVerificationViewModel
    extends StateNotifier<AadhaarOtpVerificationState> {
      final Ref ref;
  Timer? _timer;

  AadhaarOtpVerificationViewModel(this.ref)
      : super(const AadhaarOtpVerificationState()) {
    _startTimer();
  }

  void toggleReadMore() {
    state = state.copyWith(showFullText: !state.showFullText);
  }

  void updateDigit( String value) {
    state = state.copyWith(otp: value);
    isFormValid();
  }

  void toggleCheckbox() {
    state = state.copyWith(isChecked: !state.isChecked);
    isFormValid();
  }

  void resendOtp() {
    if (!state.isTimerRunning) {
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

  void isFormValid() {
    final isValid = state.otp.length == 6 && state.isChecked;
    state = state.copyWith(canAuthenticate: isValid, otpError: '');
  }

  void authenticate() {
    // You can call Usecase
    print('OTP verified for Aadhaar: ${state.otp}');
    final parentViewModel = ref.read(aadhaarOtpKycProvider.notifier);

    state = state.copyWith(isAuthenticating: true);
    Future.delayed(const Duration(seconds: 1), () {
      if (state.otp == '123456') {
        state = state.copyWith(isAuthenticating: false);
        parentViewModel.goToNextStep();
      }
      state = state.copyWith(isAuthenticating: false, otpError: "Please enter the correct OTP");
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
