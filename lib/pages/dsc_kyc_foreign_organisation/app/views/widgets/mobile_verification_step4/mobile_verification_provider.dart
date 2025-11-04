import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/mobile_verification_step4/mobile_verfication_state.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/mobile_verification_step4/mobile_verification_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final mobileVerificationProvider =
    StateNotifierProvider<MobileVerificationViewmodel, MobileVerficationState>(
  (ref) {
    return MobileVerificationViewmodel();
  },
)..registerProvider();
