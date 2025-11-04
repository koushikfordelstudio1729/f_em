import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_upload_file_step3/dsc_for_organisation_upload_file_step3_state.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_upload_file_step3/dsc_for_organisation_upload_file_step3_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final organizationDetailsStep3Provider = StateNotifierProvider<
    DscForOrganisationUploadFileStep3Viewmodel,
    DscForOrganisationUploadFileStep3State>((ref) {
  return DscForOrganisationUploadFileStep3Viewmodel();
});
