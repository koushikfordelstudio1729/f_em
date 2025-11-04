import 'package:em_signer_flutter/commons/components/buy_dsc_request/app/viewmodels/buy_dsc_request_state.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BuyDscRequestViewmodel extends StateNotifier<BuyDscRequestState> {
  final NavigationService navigationService;
  BuyDscRequestViewmodel(
    this.navigationService,
  ) : super(const BuyDscRequestState());

  final List<String> certTypes = ['Signature', 'Encryption', 'Both'];
  final List<String> validities = ['1 Year', '2 Years', '3 Years'];

  void updateCertType(String type) {
    state = state.copyWith(selectedCertType: type);
  }

  void updateValidity(String validity) {
    state = state.copyWith(selectedValidity: validity);
  }

  void toggleOutsideIndia(bool value) {
    state = state.copyWith(isOutsideIndia: value);
  }

  void handlePriceListPressed() {
    // TODO: Navigate to price list page
  }

  void handleBuyCertificatePressed() {
    // Check if residing outside India
    if (state.isOutsideIndia) {
      navigationService.navigateTo('/');
      return;
    }
    navigationService.navigateTo('/buy-renew-dsc-home');
  }
}
