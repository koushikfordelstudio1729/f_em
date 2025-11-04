// applicant_enrolment_step1_di.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'applicant_enrolment_step1_viewmodel.dart';
import 'applicant_enrolment_step1_state.dart';

final applicantEnrolmentStep1Provider = StateNotifierProvider<
    ApplicantEnrolmentStep1ViewModel, ApplicantEnrolmentStep1State>(
  (ref) => ApplicantEnrolmentStep1ViewModel(),
);
