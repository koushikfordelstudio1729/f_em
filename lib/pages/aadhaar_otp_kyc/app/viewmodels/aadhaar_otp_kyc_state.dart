import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction.dart';
import 'package:flutter/material.dart';
import '../views/aadhaar_number_form/aadhaar_number_form_widget.dart';
import '../views/aadhaar_otp_verification/aadhaar_otp_verification_widget.dart';
import '../views/pan_verification/aadhaar_pan_verification_form.dart';
import '../views/setup_credentials/aadhaar_setup_credentials_from.dart';

class AadhaarOtpKycState {
  final List<PageData> pages;
  final int currentStep;
  final int totalSteps;
  final bool isLoading;

  const AadhaarOtpKycState({
    this.pages = const [
      PageData(title: 'Aadhaar number', widget: AadhaarNumberFormWidget()),
      PageData(title: 'OTP Verification', widget: AadhaarOtpVerificationPage()),
      PageData(title: 'Pan Verification', widget: PanVerificationForm()),
      PageData(title: 'Setup Credentials', widget: SetupCredentialsPage()),
       PageData(title: 'Video verification', widget: VideoVerificationPage()),
    ],
    this.currentStep = 1,
    this.totalSteps = 6,
    this.isLoading = false,
  });

  AadhaarOtpKycState copyWith({
    int? currentStep,
    bool? isLoading,
  }) {
    return AadhaarOtpKycState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}

class PageData {
  final String title;
  final Widget widget;

  const PageData({required this.title, required this.widget});
}
