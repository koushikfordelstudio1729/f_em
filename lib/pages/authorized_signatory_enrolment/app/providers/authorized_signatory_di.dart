import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/viewmodels/authorized_signatory_state.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/viewmodels/authorized_signatory_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final authorizedSignatoryProvider = StateNotifierProvider<
    AuthorizedSignatoryViewmodel, AuthorizedSignatoryState>((ref) {
  return AuthorizedSignatoryViewmodel();
});
