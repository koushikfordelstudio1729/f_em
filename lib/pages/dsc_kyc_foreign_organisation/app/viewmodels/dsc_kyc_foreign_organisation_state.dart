import 'package:em_signer_flutter/commons/app/app_router.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction.dart';
import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction_footer.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/viewmodels/dsc_kyc_foreign_organisation_viewmodels.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_footer.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step1/dsc_kyc_foreign_organisation_step1.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step2/dsc_kyc_foreign_organisation_step2.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/mobile_verification_step4/mobile_verification_footer.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/mobile_verification_step4/mobile_verification_page.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/setup_credentials_step3/otp_verification_footer.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../views/widgets/setup_credentials_step3/setup_credentials_page.dart';

class DscKycForeignOrganisationState {
  final bool isLoading;
  final String email;
  final bool isDscAddressSameAsBilling;
  final String addressLine1;
  final String addressLine2;
  final String selectedCountry;
  final String zipCode;
  final String state;
  final String selectedDistrict;
  final String selectedCurrency;
  final String phoneNumber;

  final int currentStep;
  final int totalSteps;
  final List<PageData> pages;

  DscKycForeignOrganisationState({
    required this.isLoading,
    required this.email,
    required this.isDscAddressSameAsBilling,
    required this.addressLine1,
    required this.addressLine2,
    required this.selectedCountry,
    required this.zipCode,
    required this.state,
    required this.selectedDistrict,
    required this.selectedCurrency,
    required this.phoneNumber,
    this.currentStep = 1,
    this.totalSteps = 5,
    required this.pages,
  });

  factory DscKycForeignOrganisationState.initial() {
    final List<PageData> initialPages = [
      const PageData(
        page: DscKycForeignOrganisationStep1(),
        title: "Applicant details",
      ),
      const PageData(
        page: DscKycForeignOrganisationStep2(),
        title: "Upload files",
      ),
      const PageData(
        page: SetupCredentialsPage(),
        title: "Setup credentials",
      ),
      const PageData(
        title: 'Verify mobile number',
        page: MobileVerificationPage(),
      ),
      const PageData(
        title: 'Video verification',
        page: VideoVerificationPage(),
      ),
    ];
    return DscKycForeignOrganisationState(
      isLoading: false,
      email: '',
      isDscAddressSameAsBilling: false,
      addressLine1: '',
      addressLine2: '',
      selectedCountry: 'India',
      zipCode: '',
      state: '',
      selectedDistrict: 'Mumbai',
      selectedCurrency: 'INR',
      phoneNumber: '+91756342563',
      currentStep: 1,
      totalSteps: initialPages.length,
      pages: initialPages,
    );
  }

  DscKycForeignOrganisationState copyWith({
    bool? isLoading,
    String? email,
    bool? isDscAddressSameAsBilling,
    String? addressLine1,
    String? addressLine2,
    String? selectedCountry,
    String? zipCode,
    String? state,
    String? selectedDistrict,
    String? selectedCurrency,
    String? phoneNumber,
    int? currentStep,
    int? totalSteps,
    List<PageData>? pages,
  }) {
    return DscKycForeignOrganisationState(
      isLoading: isLoading ?? this.isLoading,
      email: email ?? this.email,
      isDscAddressSameAsBilling:
          isDscAddressSameAsBilling ?? this.isDscAddressSameAsBilling,
      addressLine1: addressLine1 ?? this.addressLine1,
      addressLine2: addressLine2 ?? this.addressLine2,
      selectedCountry: selectedCountry ?? this.selectedCountry,
      zipCode: zipCode ?? this.zipCode,
      state: state ?? this.state,
      selectedDistrict: selectedDistrict ?? this.selectedDistrict,
      selectedCurrency: selectedCurrency ?? this.selectedCurrency,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      currentStep: currentStep ?? this.currentStep,
      totalSteps: totalSteps ?? this.totalSteps,
      pages: pages ?? this.pages,
    );
  }

  bool get isFormValid {
    return email.isNotEmpty &&
        EmailValidator.isValid(email) &&
        addressLine1.isNotEmpty &&
        addressLine2.isNotEmpty &&
        selectedCountry.isNotEmpty &&
        zipCode.isNotEmpty &&
        state.isNotEmpty &&
        selectedDistrict.isNotEmpty &&
        selectedCurrency.isNotEmpty;
  }

  PageData get currentPageData => pages[currentStep - 1];
  Widget get currentPage => currentPageData.page;
  String get currentTitle => currentPageData.title;

  Widget currentFooter(
      BuildContext context,
      DscKycForeignOrganisationState state,
      DscKycForeignOrganisationViewmodels viewmodel) {
    switch (state.currentStep) {
      case 1:
      case 2:
        return const DscKycForeignOrganisationFooter();
      case 3:
        return const OtpVerificationFooter();
      case 4:
        return const MobileVerificationFooter();
      case 5:
        return VideoVerificationFooter(
          onVideoSubmit: () => context.push('/kyc-application'),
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
