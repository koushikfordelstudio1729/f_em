import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/viewmodels/kyc_enrolment_verify_esign_state.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/viewmodels/kyc_enrolment_verify_esign_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final kycEnrolmentVerifyEsignProvider = StateNotifierProvider<
    KycEnrolmentVerifyEsignViewmodel, KycEnrolmentVerifyEsignState>(
  (ref) => KycEnrolmentVerifyEsignViewmodel(
    ref: ref,
    navigationService: ref.read(navigationServiceProvider),
  ),
)..registerProvider();
