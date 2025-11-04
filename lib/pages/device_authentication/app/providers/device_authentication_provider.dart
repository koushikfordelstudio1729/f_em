import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/viewmodels/device_authentication_state.dart';
import 'package:em_signer_flutter/pages/device_authentication/app/viewmodels/device_authentication_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final deviceAuthenticationProvider = StateNotifierProvider<
    DeviceAuthenticationViewmodel, DeviceAuthenticationState>(
  (ref) {
    return DeviceAuthenticationViewmodel();
  },
)..registerProvider();
