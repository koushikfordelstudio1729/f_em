import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'organization_applicant_step_1_viewmodel.dart';
import 'organization_applicant_step_1_state.dart';

final organizationApplicantStepOneProvider = StateNotifierProvider.autoDispose<
    OrganizationApplicantStepOneViewModel, OrganizationApplicantStepOneState>(
  (ref) => OrganizationApplicantStepOneViewModel(ref),
);
