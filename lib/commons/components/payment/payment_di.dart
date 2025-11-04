import 'package:em_signer_flutter/commons/components/payment/payment_state.dart';
import 'package:em_signer_flutter/commons/components/payment/payment_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final paymentProvider =
    StateNotifierProvider<PaymentViewmodel, PaymentState>((ref) {
  return PaymentViewmodel();
});
