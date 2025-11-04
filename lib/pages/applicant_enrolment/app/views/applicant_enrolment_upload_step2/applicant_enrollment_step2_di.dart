// applicant_enrolment_step2_di.dart
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_upload_step2/applicant_enrollment_step2_state.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_upload_step2/applicant_enrollment_step2_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final applicantEnrolmentStep2Provider = StateNotifierProvider<
    ApplicantEnrolmentStep2ViewModel, ApplicantEnrolmentStep2State>(
  (ref) => ApplicantEnrolmentStep2ViewModel(),
);
