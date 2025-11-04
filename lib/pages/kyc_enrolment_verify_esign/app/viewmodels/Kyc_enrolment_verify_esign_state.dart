import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_download_password_screen.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_page.dart';
import 'package:flutter/material.dart';

class KycEnrolmentVerifyEsignState {
  final List<PageData> pages;
  final int currentStep;
  final int totalSteps;
  final bool isLoading;

  const KycEnrolmentVerifyEsignState({
    this.pages = const [
      PageData(
          title: 'Subscriber Agreement', widget: SubscriberAgreementPage()),
      PageData(
          title: 'Set Downlaod Password', widget: SetDownloadPasswordPage()),
    ],
    this.currentStep = 1,
    this.totalSteps = 2,
    this.isLoading = false,
  });

  KycEnrolmentVerifyEsignState copyWith({
    int? currentStep,
    bool? isLoading,
  }) {
    return KycEnrolmentVerifyEsignState(
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  String toString() {
    return 'KycEnrolmentVerifyEsignState(currentStep: $currentStep, totalSteps: $totalSteps, isLoading: $isLoading, )';
  }
}

class PageData {
  final String title;
  final Widget widget;

  const PageData({required this.title, required this.widget});
}
