import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dsc_foreign_applicant_step1_state.dart';
import 'dsc_foreign_applicant_step1_view_model.dart';

final dscForeignApplicantStep1Provider = StateNotifierProvider<
    DscForeignApplicantStep1ViewModel, DscForeignApplicantStep1State>(
  (ref) => DscForeignApplicantStep1ViewModel(ref,
    ref.read(navigationServiceProvider)
  ),
);
