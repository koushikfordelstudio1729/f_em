import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_download_certificate/organization_applicant_download_certificate_widget.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_step_1/organization_applicant_step_1_widget.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_step_2/organization_applicant_step_2_widget.dart';
import 'package:em_signer_flutter/pages/organization_applicant/domain/entities/organization_applicant_entity.dart';
import 'package:flutter/material.dart';

class OrganizationApplicantState {
  final List<PageData> pages;
  final int currentPage;
  final int totalSteps;
  final bool isLoading;
  final OrganizationApplicantEntity? applicantEntity;

  const OrganizationApplicantState({
    this.pages = const [
      PageData(
          title: 'Verify applicant',
          widget: OrganizationApplicantStepOneWidget()),
      PageData(title: 'KYC PIN', widget: OrganizationApplicantStepTwoWidget()),
      PageData(
          title: 'Download certificate',
          widget: OrganizationApplicantDownloadCertificateFormWidget()),
    ],
    this.currentPage = 1,
    this.totalSteps = 3,
    this.isLoading = false,
    this.applicantEntity,
  });

  OrganizationApplicantState copyWith({
    int? currentPage,
    bool? isLoading,
    OrganizationApplicantEntity? applicantEntity,
  }) {
    return OrganizationApplicantState(
      currentPage: currentPage ?? this.currentPage,
      isLoading: isLoading ?? this.isLoading,
      applicantEntity: applicantEntity ?? this.applicantEntity,
    );
  }

  @override
  String toString() {
    return 'OrganizationApplicantState(currentPage: $currentPage, isLoading: $isLoading)';
  }
}

class PageData {
  final String title;
  final Widget widget;

  const PageData({required this.title, required this.widget});
}
