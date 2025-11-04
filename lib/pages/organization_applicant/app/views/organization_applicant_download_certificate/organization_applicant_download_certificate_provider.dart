import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_download_certificate/organization_applicant_download_certificate_state.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_download_certificate/organization_applicant_download_certificate_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final organizationApplicantDownloadCertificateProvider = StateNotifierProvider<
    OrganizationApplicantDownloadCertificateViewModel,
    OrganizationApplicantDownloadCertificateState>((ref) {
  return OrganizationApplicantDownloadCertificateViewModel(
      ref, ref.read(navigationServiceProvider));
})..registerProvider();
