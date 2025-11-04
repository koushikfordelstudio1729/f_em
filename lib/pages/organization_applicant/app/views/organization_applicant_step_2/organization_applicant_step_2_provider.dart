import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'organization_applicant_step_2_state.dart';
import 'organization_applicant_step_2_viewmodel.dart';

final organizationApplicantStepTwoProvider = StateNotifierProvider.autoDispose<
    OrganizationApplicantStepTwoViewModel, OrganizationApplicantStepTwoState>(
  (ref) => OrganizationApplicantStepTwoViewModel(
    ref, 
    ref.read(navigationServiceProvider),
  ),
);
