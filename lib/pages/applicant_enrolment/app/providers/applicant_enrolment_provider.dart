import 'package:em_signer_flutter/pages/applicant_application_page/app/views/download_certificate/download_certificate_provider.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/viewmodels/applicant_enrolment_state.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/viewmodels/applicant_enrolment_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
 

final applicantEnrolmentProvider =
    StateNotifierProvider<ApplicantEnrolmentViewModel, ApplicantEnrolmentState>(
  (ref) => ApplicantEnrolmentViewModel(ref.read(navigationProvider)),
);
