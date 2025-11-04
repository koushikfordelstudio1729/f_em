import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/otp_verification/otp_verification_state.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/otp_verification/otp_verification_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final otpVerificationStateProvider =
    StateNotifierProvider<OtpVerificationViewModel, OtpVerificationState>(
        (ref) {
  return OtpVerificationViewModel();
});
