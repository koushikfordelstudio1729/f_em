import 'package:em_signer_flutter/commons/components/user_signature/app/viewmodel/user_signature_state.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/viewmodel/user_signature_viewmodel.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userSignatureProvider =
    StateNotifierProvider<UserSignatureViewModel, UserSignatureState>(
  (ref) {
    // Watch providerState to trigger recreation
    // ref.listen(providerStateProvider, (_, __) {});

    return UserSignatureViewModel();
  },
)..registerProvider();
