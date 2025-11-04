import 'package:em_signer_flutter/pages/are_you_a_partner/app/viewmodels/link_your_partner_account_state.dart';
import 'package:em_signer_flutter/pages/are_you_a_partner/app/viewmodels/link_your_partner_account_viewmodel.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final linkYourPartnerAccountProvider =
    StateNotifierProvider<LinkYourPartnerAccountViewModel, LinkYourPartnerAccountState>(
  (ref) => LinkYourPartnerAccountViewModel(ref.read(navigaitonProvider)),
);
