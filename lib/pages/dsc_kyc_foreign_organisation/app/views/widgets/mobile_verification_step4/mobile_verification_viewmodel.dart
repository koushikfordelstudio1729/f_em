import 'dart:async';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/mobile_verification_step4/mobile_verfication_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MobileVerificationViewmodel extends StateNotifier<MobileVerficationState>
    with ResettableNotifier<MobileVerficationState> {
  Timer? _timer;

  MobileVerificationViewmodel() : super(const MobileVerficationState());

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void updateMobileNumber(String mobileNumber) {
    state = state.copyWith(mobileNumber: mobileNumber);
  }

  void updateOtp(String otp) {
    state = state.copyWith(otp: otp);
  }

  void toggleIsMobileField() {
    state = state.copyWith(isMobileField: !state.isMobileField, otp: '');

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
      _startTimer();
    }
  }

  bool isMobileVerificationValid() {
    if (state.isMobileField) {
      final isValid = _isMobileNumberValid(state.mobileNumber);
      return isValid;
    } else {
      return _isOtpValid(state.otp);
    }
  }

  bool _isMobileNumberValid(String mobileNumber) {
    if (mobileNumber.isEmpty) return false;

    return MobileValidator.isValid(mobileNumber);
  }

  bool _isOtpValid(String otp) {
    if (otp.isEmpty) return false;

    final cleanOtp = otp.replaceAll(RegExp(r'[^\d]'), '');

    final otpRegex = RegExp(r'^\d{4}$');
    final isValid = otpRegex.hasMatch(cleanOtp);

    return isValid;
  }

  @override
  void reset() {
    state = const MobileVerficationState();
  }
}
