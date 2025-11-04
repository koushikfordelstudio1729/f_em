import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/buy_dsc_foreign_address_info.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_details_step1/dsc_foreign_applicant_details_step1.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_upload_step2/dsc_foreign_applicant_upload_step2.dart';
import 'package:flutter/material.dart';

class DscKycForeignIndividualState {
  final List<PageData> pages;
  final int currentStep;
  final int totalSteps;
  final bool isLoading;

  const DscKycForeignIndividualState({
    this.pages = const [
      PageData(title: 'Address Details', widget: BuyDscForeignAddressInfo()),
      PageData(
          title: 'Applicant details',
          widget: DscForeignApplicantDetailsStep1()),
      PageData(title: 'Upload files', widget: DscForeignApplicantUploadStep2View()),
    ],
    this.currentStep = 1,
    this.totalSteps = 3,
    this.isLoading = false,
  });

  DscKycForeignIndividualState copyWith({
    int? currentStep,
    bool? isLoading,
  }) {
    return DscKycForeignIndividualState(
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
