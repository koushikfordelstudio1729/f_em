import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step3/authorized_signatory_enrolment_step3_state.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step3/authorized_signatory_enrolment_step3_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authorizedSignatoryEnrolmentStep3Provider = StateNotifierProvider<
    AuthorizedSignatoryEnrolmentStep3Viewmodel,
    AuthorizedSignatoryEnrolmentStep3State>((ref) {
  return AuthorizedSignatoryEnrolmentStep3Viewmodel();
});
