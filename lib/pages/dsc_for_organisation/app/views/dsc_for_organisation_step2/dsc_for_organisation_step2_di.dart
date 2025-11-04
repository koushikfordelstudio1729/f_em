import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_step2/organization_details_step2_state.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_step2/organization_details_step2_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final organizationDetailsStep2Provider = StateNotifierProvider<
    OrganizationDetailsStep2ViewModel, OrganizationDetailsStep2State>((ref) {
  return OrganizationDetailsStep2ViewModel();
});
