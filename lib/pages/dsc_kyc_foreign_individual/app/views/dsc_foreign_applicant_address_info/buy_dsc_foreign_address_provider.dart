import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'buy_dsc_foreign_address_state.dart';
import 'buy_dsc_foreign_address_viewmodel.dart';

final buyDscForeignAddressProvider = StateNotifierProvider<
    BuyDscForeignAddressViewModel, BuyDscForeignAddressState>(
  (ref) => BuyDscForeignAddressViewModel(ref, ref.read(navigaitonProvider)),
)..registerProvider();
