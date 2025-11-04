import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step2/authorized_details_step2_state.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step2/authorized_signatory_details_step2_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authorizedDetailsStep2Provider = StateNotifierProvider<
    AuthorizedSignatoryDetailsStep2Viewmodel, AuthorizedDetailsStep2State>((ref) {
  return AuthorizedSignatoryDetailsStep2Viewmodel();
});
