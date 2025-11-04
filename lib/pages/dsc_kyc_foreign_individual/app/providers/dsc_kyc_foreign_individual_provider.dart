import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/viewmodels/dsc_kyc_foreign_individual_state.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/viewmodels/dsc_kyc_foreign_individual_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dscKycForeignIndividualProvider = StateNotifierProvider.autoDispose<
        DscKycForeignIndividualViewmodel, DscKycForeignIndividualState>(
    (ref) => DscKycForeignIndividualViewmodel(
        ref, ref.read(navigationServiceProvider)))
  ..registerProvider();
