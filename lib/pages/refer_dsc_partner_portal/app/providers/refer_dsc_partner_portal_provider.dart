import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_provider.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/viewmodels/refer_dsc_partner_portal_state.dart';
import 'package:em_signer_flutter/pages/refer_dsc_partner_portal/app/viewmodels/refer_dsc_partner_portal_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final referDscPartnerPortalProvider = StateNotifierProvider<
    ReferDscPartnerPortalViewModel, ReferDscPartnerPortalState>(
  (ref) => ReferDscPartnerPortalViewModel(
    ref.read(navigaitonProvider)
  ),
)..registerProvider();
