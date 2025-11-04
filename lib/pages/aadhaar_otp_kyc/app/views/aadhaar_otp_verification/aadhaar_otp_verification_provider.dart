import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'aadhaar_otp_verification_viewmodel.dart';
import 'aadhaar_otp_verification_state.dart';

final aadhaarOtpVerificationProvider = StateNotifierProvider<
    AadhaarOtpVerificationViewModel, AadhaarOtpVerificationState>((ref) {
  return AadhaarOtpVerificationViewModel(ref);
})..registerProvider();
