import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/download_certificate/download_certificate_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dsc_foreign_applicant_upload_step2_viewmodel.dart';
import 'dsc_foreign_applicant_upload_step2_state.dart';

final dscForeignApplicantUploadStep2Provider = StateNotifierProvider<
    DscForeignApplicantUploadStep2ViewModel,
    DscForeignApplicantUploadStep2State>(
  (ref) => DscForeignApplicantUploadStep2ViewModel(ref.read(navigationProvider)),
)..registerProvider();
