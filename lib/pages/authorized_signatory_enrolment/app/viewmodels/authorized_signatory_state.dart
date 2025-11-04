import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/widget/video_verification_footer_wrapper.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction.dart';
import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction_footer.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step1/authorized_signatory_enrolment_step1.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step2/authorized_signatory_enrolment_step2.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step3/authorized_signatory_enrolment_step3.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_upload_file_step4/authorized_signatory_enrolment_upload_file_step4.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/email_verification/email_verification_view.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/email_verification/widget/email_verification_footer.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/otp_verification/otp_verification_view.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/otp_verification/widget/otp_verification_footer.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/widget/authorized_signatory_enrolment_footer.dart';
import 'package:em_signer_flutter/commons/components/payment/payment_view.dart';

class AuthorizedSignatoryState {
  final bool isLoading;
  final bool isChecked;
  final String? gstin;
  final bool isFormValid;

  final bool showAdditionalOrganisationFields;
  final String? organizationType;
  final String? legalName;
  final String? pan;
  final String? postalCode;
  final bool showAddressField;

  final String? addressLine1;
  final String? addressLine2;
  final String? addressPostalCode;
  final String? addressState;
  final String? addressCity;
  final String? addressCountry;
  final String? incorporationDate;
  final int currentStep;
  final int totalSteps;
  final List<PageData> pages;

  AuthorizedSignatoryState({
    required this.isLoading,
    required this.isChecked,
    this.gstin,
    required this.isFormValid,
    required this.showAdditionalOrganisationFields,
    this.organizationType,
    this.legalName,
    this.pan,
    this.postalCode,
    this.showAddressField = false,
    this.addressLine1,
    this.addressLine2,
    this.addressPostalCode,
    this.addressState,
    this.addressCity,
    this.addressCountry,
    this.incorporationDate,
    this.currentStep = 1,
    this.totalSteps = 8,
    required this.pages,
  });

  factory AuthorizedSignatoryState.initial() {
    final List<PageData> initialPages = [
      const PageData(
        page: AuthorizedSignatoryEnrolmentForm(),
        title: "Organisation details",
      ),
      const PageData(
        page: AuthorizedSignatoryEnrolmentStep2(),
        title: "Authorized signatory details",
      ),
      const PageData(
        page: AuthorizedSignatoryEnrolmentStep3(),
        title: "Applicant information",
      ),
      const PageData(
        page: AuthorizedSignatoryEnrolmentUploadFileStep4(),
        title: "Upload files",
      ),
      const PageData(
        page: OtpVerificationView(),
        title: "OTP Verification",
      ),
      const PageData(
        page: EmailVerificationView(),
        title: "Verify email ID",
      ),
      const PageData(
        page: VideoVerificationPage(),
        title: "Video verification",
      ),
      const PageData(
        page: PaymentView(),
        title: "Payment",
      ),
    ];

    return AuthorizedSignatoryState(
      isLoading: false,
      isChecked: false,
      gstin: null,
      isFormValid: false,
      showAdditionalOrganisationFields: false,
      organizationType: null,
      legalName: null,
      pan: null,
      postalCode: null,
      showAddressField: false,
      addressLine1: null,
      addressLine2: null,
      addressPostalCode: null,
      addressState: null,
      addressCity: null,
      addressCountry: null,
      incorporationDate: null,
      currentStep: 1,
      totalSteps: initialPages.length,
      pages: initialPages,
    );
  }

  AuthorizedSignatoryState copyWith({
    bool? isLoading,
    bool? isChecked,
    String? gstin,
    bool? isFormValid,
    bool? showAdditionalOrganisationFields,
    String? organizationType,
    String? legalName,
    String? pan,
    String? postalCode,
    bool? showAddressField,
    String? addressLine1,
    String? addressLine2,
    String? addressPostalCode,
    String? addressState,
    String? addressCity,
    String? addressCountry,
    String? incorporationDate,
    int? currentStep,
    int? totalSteps,
    List<PageData>? pages,
  }) {
    return AuthorizedSignatoryState(
      isLoading: isLoading ?? this.isLoading,
      isChecked: isChecked ?? this.isChecked,
      gstin: gstin ?? this.gstin,
      isFormValid: isFormValid ?? this.isFormValid,
      showAdditionalOrganisationFields: showAdditionalOrganisationFields ??
          this.showAdditionalOrganisationFields,
      organizationType: organizationType ?? this.organizationType,
      legalName: legalName ?? this.legalName,
      pan: pan ?? this.pan,
      postalCode: postalCode ?? this.postalCode,
      showAddressField: showAddressField ?? this.showAddressField,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      addressPostalCode: addressPostalCode ?? this.addressPostalCode,
      addressState: addressState ?? this.addressState,
      addressCity: addressCity ?? this.addressCity,
      addressCountry: addressCountry ?? this.addressCountry,
      incorporationDate: incorporationDate ?? this.incorporationDate,
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      pages: pages ?? this.pages,
    );
  }

  PageData get currentPageData => pages[currentStep - 1];
  Widget get currentPage => currentPageData.page;
  String get currentTitle => currentPageData.title;

  Widget get currentFooter {
    switch (currentStep) {
      case 1:
      case 2:
      case 3:
      case 4:
        return const AuthorizedSignatoryEnrolmentFooter();
      case 5:
        return const OtpVerificationFooter();
      case 6:
        return const EmailVerificationFooter();
      case 7: return const VideoVerificationFooterWrapper();
      default:
        return const SizedBox.shrink();
    }
  }
}

class PageData {
  final Widget page;
  final String title;

  const PageData({
    required this.page,
    required this.title,
  });
}
