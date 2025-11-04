import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/views/renew_dsc_address_form/renew_dsc_address_widget.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/views/renew_dsc_otp_verification/buy_renew_dsc_otp_verification_widget.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/views/renew_dsc_widget/buy_renew_dsc_widget.dart';
import 'package:flutter/material.dart';

class BuyRenewDscState {
  // User-entered data
  final String mobile;
  final String otp;
  final bool isOtpValid;
  final bool isBelongsToMe;
  final bool isFormValid;

  // UI-related state
  final bool isLoading;
  final int secondsRemaining;

  // Steps
  final List<PageData> pages;
  final int currentStep;
  final int totalSteps;

  // Error handling
  final String? error;
  final String otpError;

  const BuyRenewDscState({
    this.mobile = '',
    this.otp = '',
    this.isOtpValid = true,
    this.isBelongsToMe = false,
    this.isFormValid = false,
    this.isLoading = false,
    this.secondsRemaining = 30,
    this.pages = const [
      PageData(title: 'Buy/renew DSC', widget: BuyRenewDscWidget()),
      PageData(
          title: "MobileVerificaiton",
          widget: BuyRenewDscOtpVerificationWidget()),
      PageData(title: 'Address', widget: RenewDscAddressWidget())
    ],
    this.currentStep = 1,
    this.totalSteps = 3,
    this.error,
    this.otpError = '',
  });

  bool get isOtpExpired => secondsRemaining <= 0;

  BuyRenewDscState copyWith({
    String? mobile,
    String? otp,
    bool? isLoading,
    int? secondsRemaining,
    bool? isBelongsToMe,
    bool? isFormValid,
    int? currentStep,
    String? error,
    String? otpError,
    bool? isOtpValid,
  }) {
    return BuyRenewDscState(
      mobile: mobile ?? this.mobile,
      otp: otp ?? this.otp,
      isBelongsToMe: isBelongsToMe ?? this.isBelongsToMe,
      isLoading: isLoading ?? this.isLoading,
      secondsRemaining: secondsRemaining ?? this.secondsRemaining,
      isFormValid: isFormValid ?? this.isFormValid,
      currentStep: currentStep ?? this.currentStep,
      error: error ?? this.error,
      otpError: otpError ?? this.otpError,
      isOtpValid: isOtpValid ?? this.isOtpValid,
    );
  }
}

class PageData {
  final String title;
  final Widget widget;

  const PageData({required this.title, required this.widget});
}
