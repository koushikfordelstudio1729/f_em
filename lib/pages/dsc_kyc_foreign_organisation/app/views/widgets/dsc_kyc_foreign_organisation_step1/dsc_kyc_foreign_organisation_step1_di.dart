  
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step1/dsc_kyc_foreign_organisation_step1_state.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step1/dsc_kyc_foreign_organisation_step1_viewmodels.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dscKycForeignOrganisationStep1Provider =
    StateNotifierProvider<DscKycForeignOrganisationStep1Viewmodels, DscKycForeignOrganisationStep1State>((ref) {
  return DscKycForeignOrganisationStep1Viewmodels();
});