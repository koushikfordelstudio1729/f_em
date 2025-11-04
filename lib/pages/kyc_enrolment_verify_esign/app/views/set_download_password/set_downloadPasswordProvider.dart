import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_password_state.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/set_download_password/set_password_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final navigationProvider = Provider((ref) {
  return ref.watch(navigationServiceProvider);
});

final setDownloadPasswordViewmodelProvider = StateNotifierProvider<
    SetDownloadPasswordViewmodel, SetDownloadPasswordState>(
  (ref) {
    final navigationService = ref.read(navigationProvider);
    return SetDownloadPasswordViewmodel(navigationService);
  },
);
