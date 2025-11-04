import 'package:em_signer_flutter/pages/partner_profile/app/viewmodels/partner_profile_state.dart';
import 'package:em_signer_flutter/pages/partner_profile/app/viewmodels/partner_profile_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final partnerProfileProvider = StateNotifierProvider<PartnerProfileViewmodel, PartnerProfileState>(
  (ref) => PartnerProfileViewmodel(),
);