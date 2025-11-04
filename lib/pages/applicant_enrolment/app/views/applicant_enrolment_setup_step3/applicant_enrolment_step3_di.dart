// applicant_enrolment_step3_di.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'applicant_enrolment_step3_viewmodel.dart';
import 'applicant_enrolment_step3_state.dart';

final applicantEnrolmentStep3Provider = StateNotifierProvider<
    ApplicantEnrolmentStep3ViewModel, ApplicantEnrolmentStep3State>(
  (ref) => ApplicantEnrolmentStep3ViewModel(),
);
