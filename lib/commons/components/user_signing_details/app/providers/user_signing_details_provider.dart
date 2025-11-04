import 'package:em_signer_flutter/commons/components/user_signing_details/app/viewmodels/user_signing_details_state.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/viewmodels/user_signing_details_viewmodel.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userSigningDetailsProvider =
    StateNotifierProvider<UserSigningDetailsViewmodel, UserSigningDetailsState>(
        (ref) {
  return UserSigningDetailsViewmodel();
})
      ..registerProvider();
