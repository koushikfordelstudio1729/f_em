import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_verify_step4/applicant_enrolment_step4_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'applicant_enrolment_step4_state.dart';

final applicantEnrolmentStep4Provider = StateNotifierProvider<
    ApplicantEnrolmentStep4ViewModel, ApplicantEnrolmentStep4State>(
  (ref) => ApplicantEnrolmentStep4ViewModel(
    ref.read(navigationServiceProvider),
    ref,
  ),
)..registerProvider();
