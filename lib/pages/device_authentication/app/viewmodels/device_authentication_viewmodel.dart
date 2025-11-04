import 'dart:async';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/viewmodels/device_authentication_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeviceAuthenticationViewmodel
    extends StateNotifier<DeviceAuthenticationState> {
  DeviceAuthenticationViewmodel() : super(const DeviceAuthenticationState());

  Timer? _otpTimer;

  @override
  void dispose() {
    _otpTimer?.cancel();
    super.dispose();
  }

  void updateUsername(String username) {
    final isValid = _validateUsername(username);
    state = state.copyWith(
      username: username,
      isUsernameValid: isValid,
      errorMessage: null,
    );
  }

  bool _validateUsername(String username) {
    return username.trim().length >= 3;
  }

  void updatePin(String pin) {
    final isValid = _validatePin(pin);
    state = state.copyWith(
      pin: pin,
      isPinValid: isValid,
      errorMessage: null,
    );
  }

  bool _validatePin(String pin) {
    return pin.length >= 4 && RegExp(r'^\d+$').hasMatch(pin);
  }

  void updateMobile(String mobile) {
    final isValid = MobileValidator.isValid(mobile);
    state = state.copyWith(
      mobile: mobile,
      isMobileValid: isValid,
      errorMessage: null,
    );
  }

  void updateOtp(String otp) {
    final isValid = _validateOtp(otp);
    state = state.copyWith(
      otp: otp,
      isOtpValid: isValid,
      errorMessage: null,
    );
  }

  bool _validateOtp(String otp) {
    return otp.length == 4 && RegExp(r'^\d+$').hasMatch(otp);
  }

  void updateApplicationNumber(String applicationNumber) {
    final isValid = _validateApplicationNumber(applicationNumber);
    state = state.copyWith(
      applicationNumber: applicationNumber,
      isApplicationNumberValid: isValid,
      errorMessage: null,
    );
  }

  bool _validateApplicationNumber(String applicationNumber) {
    return applicationNumber.trim().isNotEmpty;
  }

  void updatePassword(String password) {
    final isValid = _validatePassword(password);
    state = state.copyWith(
      password: password,
      isPasswordValid: isValid,
      errorMessage: null,
    );
  }

  bool _validatePassword(String password) {
    return password.length >= 6;
  }

  Future<void> requestOtp() async {
    if (!state.canProceedFromDeviceAuth) return;

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Start OTP timer
      _startOtpTimer();

      state = state.copyWith(
        isLoading: false,
        otpTimer: 60,
        canResendOtp: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to send OTP. Please try again.',
      );
    }
  }

  Future<void> verifyOtp() async {
    if (!state.canProceedFromOtp) return;

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      state = state.copyWith(isLoading: false);

      // Navigation will be handled in the UI
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Invalid OTP. Please try again.',
      );
    }
  }

  Future<void> downloadCertificate() async {
    if (!state.canDownloadCertificate) return;

    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 3));

      state = state.copyWith(isLoading: false);

      // Success handling will be done in UI
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to download certificate. Please try again.',
      );
    }
  }

  Future<void> resendOtp() async {
    if (!state.canResendOtp) return;

    state = state.copyWith(errorMessage: null);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Restart timer
      _startOtpTimer();

      state = state.copyWith(
        isLoading: false,
        otpTimer: 60,
        canResendOtp: false,
        otp: '',
        isOtpValid: false,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to resend OTP. Please try again.',
      );
    }
  }

  void _startOtpTimer() {
    _otpTimer?.cancel();
    _otpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.otpTimer > 0) {
        state = state.copyWith(
          otpTimer: state.otpTimer - 1,
          canResendOtp: state.otpTimer <= 1,
        );
      } else {
        timer.cancel();
        state = state.copyWith(canResendOtp: true);
      }
    });
  }

  String formatTimer(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  void clearData() {
    _otpTimer?.cancel();
    state = const DeviceAuthenticationState();
  }
}
