import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/email_verification/email_verification_state.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/email_verification/email_verification_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final emailVerificationStateProvider =
    StateNotifierProvider<EmailVerificationViewmodel, EmailVerificationState>(
        (ref) {
  return EmailVerificationViewmodel();
});
