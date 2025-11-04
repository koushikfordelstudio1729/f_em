import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/custom_authentication/app/viewmodels/custom_authentication_pin_create_state.dart';
import 'package:em_signer_flutter/pages/custom_authentication/app/views/widgets/submission_successful_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomAuthenticationPinCreateViewmodel
    extends StateNotifier<CustomAuthenticationPinCreateState> {
  CustomAuthenticationPinCreateViewmodel()
      : super(const CustomAuthenticationPinCreateState());

  void updateSetupPin(String pin) {
    state = state.copyWith(setupPin: pin);
  }

  void updateConfirmPin(String pin) {
    state = state.copyWith(confirmPin: pin);
  }

  void toggleObscure() {
    state = state.copyWith(obscurePin: !state.obscurePin);
  }

  void toggleFingerprint(bool enabled) {
    state = state.copyWith(fingerprintEnabled: enabled);
  }

  bool isSetupCredentialsValid() {
    return state.setupPin.length == 4 &&
        state.confirmPin.length == 4 &&
        state.setupPin == state.confirmPin;
  }

  void submit(BuildContext context) {
    openCustomBottomSheet(
        context: context, child: const SubmissionSuccessfulBottomsheet());
  }
}
