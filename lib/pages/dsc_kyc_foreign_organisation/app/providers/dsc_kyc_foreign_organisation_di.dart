

import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/viewmodels/dsc_kyc_foreign_organisation_state.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/viewmodels/dsc_kyc_foreign_organisation_viewmodels.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dscKycForeignOrganisationProvider =
    StateNotifierProvider<DscKycForeignOrganisationViewmodels, DscKycForeignOrganisationState>((ref) {
  return DscKycForeignOrganisationViewmodels();
});