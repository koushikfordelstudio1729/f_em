// // lib/commons/providers/provider_state_notifier.dart

// import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// class ProviderStateNotifier extends StateNotifier<int> {
//   ProviderStateNotifier() : super(0);
//   void reset() => state++;
// }

// final providerStateProvider =
//     StateNotifierProvider<ProviderStateNotifier, int>((ref) {
//   return ProviderStateNotifier();
// })
//       ..registerProvider();

// // Helper mixin to make providers resettable
// mixin ResettableProvider {
//   void reset();
// }
