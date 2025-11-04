import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'renew_dsc_address_state.dart';
import 'renew_dsc_address_viewmodel.dart';

final renewDscAddressProvider =
    StateNotifierProvider<RenewDscAddressViewModel, RenewDscAddressState>(
  (ref) => RenewDscAddressViewModel(
    ref.read(navigationServiceProvider),ref
  ),
);
