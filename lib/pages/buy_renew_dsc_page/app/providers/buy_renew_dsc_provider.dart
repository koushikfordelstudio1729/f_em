import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_provider.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/viewmodels/buy_renew_dsc_state.dart';
import 'package:em_signer_flutter/pages/buy_renew_dsc_page/app/viewmodels/buy_renew_dsc_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final buyRenewDscProvider =
    StateNotifierProvider<BuyRenewDscViewModel, BuyRenewDscState>(
  (ref) => BuyRenewDscViewModel(ref.read(navigaitonProvider)),
)..registerProvider();
