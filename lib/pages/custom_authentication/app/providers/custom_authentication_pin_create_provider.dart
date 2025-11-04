import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/custom_authentication/app/viewmodels/custom_authentication_pin_create_state.dart';
import 'package:em_signer_flutter/pages/custom_authentication/app/viewmodels/custom_authentication_pin_create_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final customAuthenticationPinCreateProvider = StateNotifierProvider<
    CustomAuthenticationPinCreateViewmodel, CustomAuthenticationPinCreateState>(
  (ref) {
    return CustomAuthenticationPinCreateViewmodel();
  },
)..registerProvider();
