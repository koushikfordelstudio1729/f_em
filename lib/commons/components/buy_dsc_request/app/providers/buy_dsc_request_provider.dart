import 'package:em_signer_flutter/commons/components/buy_dsc_request/app/viewmodels/buy_dsc_request_state.dart';
import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../viewmodels/buy_dsc_request_viewmodel.dart';

final buyDscRequestViewmodelProvider =
    StateNotifierProvider<BuyDscRequestViewmodel, BuyDscRequestState>(
  (ref) => BuyDscRequestViewmodel(ref.read(navigationServiceProvider)),
);
