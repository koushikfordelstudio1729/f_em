import 'package:em_signer_flutter/commons/components/payment/payment_di.dart';
import 'package:em_signer_flutter/commons/components/payment/payment_state.dart';
import 'package:em_signer_flutter/commons/components/payment/payment_view.dart';
import 'package:em_signer_flutter/commons/components/payment/widget/payment_footer.dart';
import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction.dart';
import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction_footer.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/providers/organization_details_di.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_step1/dsc_for_organisation_form.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_step2/dsc_for_organisation_step2.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_upload_file_step3/dsc_for_organisation_upload_file_step3.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/email_verification/email_verification_view.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/email_verification/widget/email_verification_footer.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/otp_verification/otp_verification_view.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/otp_verification/widget/otp_verification_footer.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/widget/dsc_for_organisation_footer.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrganizationDetailsState {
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

  OrganizationDetailsState({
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
    this.totalSteps = 7,
    required this.pages,
  });

  factory OrganizationDetailsState.initial() {
    final List<PageData> initialPages = [
      const PageData(
        page: DscForOrganisationForm(),
        title: "Organisation details",
      ),
      const PageData(
        page: DscForOrganisationStep2(),
        title: "Authorized signatory details",
      ),
      const PageData(
        page: DscForOrganisationUploadFileStep3(),
        title: "Upload files",
      ),
      const PageData(
        page: OtpVerificationView(),
        title: "Signatory OTP verification",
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

    return OrganizationDetailsState(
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

  OrganizationDetailsState copyWith({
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
    return OrganizationDetailsState(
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

  Widget currentFooter(BuildContext context, OrganizationDetailsState state, dynamic ref) {
    switch (state.currentStep) {
      case 1:
      case 2:
      case 3:
        return const DscForOrganisationFooter();
      case 4:
        return const OtpVerificationFooter();
      case 5:
        return const EmailVerificationFooter();
      case 6:
        return VideoVerificationFooter(
          onVideoSubmit: () {
            ref
                .read(organizationDetailsProvider.notifier)
                .goToNextStep();
          },
        );
      case 7:
        return PaymentFooter<PaymentState>(
          provider: paymentProvider,
          isFormValidCallback: (state) => state.isFormValid,
          onPaymentSuccess: () {
            context.push('/kyc-application');
            context.pop();
          },
        );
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
