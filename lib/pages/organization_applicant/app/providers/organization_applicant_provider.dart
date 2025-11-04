import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/viewmodels/organization_applicant_state.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/viewmodels/organization_applicant_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final organizationApplicantProvider = StateNotifierProvider.autoDispose<
    OrganizationApplicantViewmodel, OrganizationApplicantState>((ref) {
  return OrganizationApplicantViewmodel(
    ref: ref,
    navigationService: ref.read(navigationServiceProvider),
  );
});
