import 'package:flutter/material.dart';

class EmailVerificationState {
  final bool isLoading;
  final bool showOtp;
  final String buttonText;
  final String email;
  final String errorText;
  final bool isOtpExpired;
  final int secondsRemaining;
  final List<TextEditingController> otpControllers;
  final bool isEmailValid;
  final bool isOtpFilled;

  EmailVerificationState({
    required this.isLoading,
    required this.showOtp,
    required this.buttonText,
    required this.email,
    required this.errorText,
    required this.isOtpExpired,
    required this.secondsRemaining,
    required this.otpControllers,
    required this.isEmailValid,
    required this.isOtpFilled,
  });

  factory EmailVerificationState.initial() {
    return EmailVerificationState(
      isLoading: false,
      showOtp: false,
      buttonText: 'Get OTP',
      email: '',
      errorText: '',
      isOtpExpired: false,
      secondsRemaining: 30,
      otpControllers: List.generate(4, (_) => TextEditingController()),
      isEmailValid: false,
      isOtpFilled: false,
    );
  }

  EmailVerificationState copyWith({
    bool? isLoading,
    bool? showOtp,
    String? buttonText,
    String? email,
    String? errorText,
    bool? isOtpExpired,
    int? secondsRemaining,
    List<TextEditingController>? otpControllers,
    bool? isEmailValid,
    bool? isOtpFilled,
  }) {
    return EmailVerificationState(
      isLoading: isLoading ?? this.isLoading,
      showOtp: showOtp ?? this.showOtp,
      buttonText: buttonText ?? this.buttonText,
      email: email ?? this.email,
      errorText: errorText ?? this.errorText,
      isOtpExpired: isOtpExpired ?? this.isOtpExpired,
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
      otpControllers: otpControllers ?? this.otpControllers,
      isEmailValid: isEmailValid ?? this.isEmailValid,
      isOtpFilled: isOtpFilled ?? this.isOtpFilled,
    );
  }
}
