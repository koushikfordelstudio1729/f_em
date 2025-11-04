import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/mobile_verification/mobile_verification_page.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/setup_credentials/setup_credentials_page.dart';
import 'package:flutter/material.dart';

class AadharEkycOfflineXmlState {
  final List<PageData> pages;
  final int currentStep;
  final int totalSteps;
  final bool isLoading;

  const AadharEkycOfflineXmlState({
    this.pages = const [
      PageData(title: 'Setup credentials', widget: SetupCredentialsPage()),
      PageData(title: 'Verify mobile number', widget: MobileVerificationPage()),
      PageData(title: 'Video verification', widget: VideoVerificationPage()),
    ],
    this.currentStep = 1,
    this.totalSteps = 3,
    this.isLoading = false,
  });

  AadharEkycOfflineXmlState copyWith({
    int? currentStep,
    bool? isLoading,
  }) {
    return AadharEkycOfflineXmlState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  String toString() {
    return 'AadharEkycOfflineXmlState(pages: $pages, currentStep: $currentStep, totalSteps: $totalSteps, isLoading: $isLoading, )';
  }
}

class PageData {
  final String title;
  final Widget widget;

  const PageData({required this.title, required this.widget});
}
