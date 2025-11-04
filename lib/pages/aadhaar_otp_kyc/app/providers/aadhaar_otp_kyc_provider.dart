import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/viewmodels/aadhaar_otp_kyc_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/aadhaar_otp_kyc_viewmodel.dart';

final aadhaarOtpKycProvider = StateNotifierProvider.autoDispose<
    AadhaarOtpKycViewModel, AadhaarOtpKycState>(
  (ref) => AadhaarOtpKycViewModel(ref,
    ref.read(navigationServiceProvider),
  ),
)..registerProvider();
