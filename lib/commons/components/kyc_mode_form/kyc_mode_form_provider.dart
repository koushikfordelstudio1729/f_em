import 'package:em_signer_flutter/commons/components/kyc_mode_form/kyc_mode_form_state.dart';
import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'kyc_mode_form_viewmodel.dart';

final kycModeFormProvider =
    StateNotifierProvider<KycModeFormViewModel, KycModeFormState>(
  (ref) => KycModeFormViewModel(
    ref.read(navigationServiceProvider),ref
  ),
);
