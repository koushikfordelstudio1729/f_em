import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step2/dsc_kyc_foreign_organisation_step2_state.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step2/dsc_kyc_foreign_organisation_step2_viewmodels.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dscKycForeignOrganisationStep2Provider = StateNotifierProvider<
    DscKycForeignOrganisationStep2Viewmodels,
    DscKycForeignOrganisationStep2State>((ref) {
  return DscKycForeignOrganisationStep2Viewmodels();
});
