import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_download_certificate/organization_applicant_download_certificate_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class OrganizationApplicantDownloadCertificateViewModel
    extends StateNotifier<OrganizationApplicantDownloadCertificateState> {
  final Ref ref;
  final NavigationService navigationService;
  OrganizationApplicantDownloadCertificateViewModel(
      this.ref, this.navigationService)
      : super(const OrganizationApplicantDownloadCertificateState());

  void onApplicationNumberChanged(String value) {
    state = state.copyWith(applicaitonNumber: value);
  }

  void onPasswordChanged(String value) {
    state = state.copyWith(password: value);
  }

  void onUnderstand() {
    state = state.copyWith(isNoticeShown: false);
  }

  void handleResendCode() {
    // TODO: Implement resend code
  }

  void handleProceed() {
    state = state.copyWith(isLoading: true);
    // Call the usecase to download the certificate
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isLoading: false);
      navigationService.go('/kyc-application');
    });
  }

  bool get isValidForm {
    return state.applicaitonNumber.isNotEmpty && state.password.isNotEmpty;
  }
}
