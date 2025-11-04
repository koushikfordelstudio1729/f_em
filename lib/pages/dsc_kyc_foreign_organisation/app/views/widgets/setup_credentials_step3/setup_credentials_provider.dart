import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/setup_credentials_step3/setup_credentials_state.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/setup_credentials_step3/setup_credentials_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final setupCredentialsProvider =
    StateNotifierProvider<SetupCredentialsViewmodel, SetupCredentialsState>(
  (ref) {
    return SetupCredentialsViewmodel();
  },
)..registerProvider();
