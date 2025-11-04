import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'aadhaar_number_form_viewmodel.dart';
import 'aadhaar_number_form_state.dart';

final aadhaarNumberFormProvider =
    StateNotifierProvider<AadhaarNumberFormViewModel, AadhaarNumberFormState>(
  (ref) => AadhaarNumberFormViewModel(ref),
)..registerProvider();
