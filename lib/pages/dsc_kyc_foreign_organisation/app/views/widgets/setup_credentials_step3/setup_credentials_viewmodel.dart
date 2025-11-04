import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/setup_credentials_step3/setup_credentials_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SetupCredentialsViewmodel extends StateNotifier<SetupCredentialsState>
    with ResettableNotifier<SetupCredentialsState> {
  SetupCredentialsViewmodel() : super(const SetupCredentialsState());

  void updateSetupUsername(String username) {
    state = state.copyWith(setupUsername: username);
    print(state);
  }

  void updateSetupPin(String pin) {
    state = state.copyWith(setupPin: pin);
  }

  void updateConfirmPin(String confirmPin) {
    state = state.copyWith(confirmPin: confirmPin);
  }

  bool isSetupCredentialsValid() {
    return state.setupUsername.trim().isNotEmpty &&
        state.setupPin.length == 4 &&
        state.confirmPin.length == 4 &&
        state.setupPin == state.confirmPin;
  }

  @override
  void reset() {
    state = const SetupCredentialsState();
  }
}
