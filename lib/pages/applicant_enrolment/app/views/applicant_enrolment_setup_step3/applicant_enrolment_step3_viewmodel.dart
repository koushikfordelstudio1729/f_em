// applicant_enrolment_step3_viewmodel.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'applicant_enrolment_step3_state.dart';

class ApplicantEnrolmentStep3ViewModel
    extends StateNotifier<ApplicantEnrolmentStep3State> {
  ApplicantEnrolmentStep3ViewModel()
      : super(ApplicantEnrolmentStep3State.initial());

  // Username methods
  void setUsername(String username) {
    state = state.copyWith(
      username: username,
      isStep3Valid: _validateStep3(username: username),
    );
  }

  // PIN methods
  void setPin(String pin) {
    final pinErrorMessage = _validatePin(pin, state.confirmPin);
    state = state.copyWith(
      pin: pin,
      pinErrorMessage: pinErrorMessage,
      isStep3Valid: _validateStep3(pin: pin, pinErrorMessage: pinErrorMessage),
    );
  }

  void setConfirmPin(String confirmPin) {
    final pinErrorMessage = _validatePin(state.pin, confirmPin);
    state = state.copyWith(
      confirmPin: confirmPin,
      pinErrorMessage: pinErrorMessage,
      isStep3Valid: _validateStep3(
          confirmPin: confirmPin, pinErrorMessage: pinErrorMessage),
    );
  }

  // PIN at specific index (for individual digit input)
  void setPinAtIndex(int index, String digit) {
    if (index < 0 || index > 3) return;

    final pinArray = state.pin.padRight(4, ' ').split('');
    pinArray[index] = digit;
    final newPin = pinArray.join('').replaceAll(' ', '');

    setPin(newPin);
  }

  void setConfirmPinAtIndex(int index, String digit) {
    if (index < 0 || index > 3) return;

    final confirmPinArray = state.confirmPin.padRight(4, ' ').split('');
    confirmPinArray[index] = digit;
    final newConfirmPin = confirmPinArray.join('').replaceAll(' ', '');

    setConfirmPin(newConfirmPin);
  }

  // Visibility toggle methods
  void togglePinVisibility() {
    final newObscureState = !state.obscurePin;
    state = state.copyWith(
      obscurePin: newObscureState,
      obscureConfirmPin: newObscureState, // Sync both to same state
    );
  }

  void toggleConfirmPinVisibility() {
    // This method now syncs with PIN visibility
    togglePinVisibility();
  }

  // Validation helpers
  bool _validateStep3({
    String? username,
    String? pin,
    String? confirmPin,
    String? pinErrorMessage,
  }) {
    final currentState = state;
    final usernameValue = username ?? currentState.username;
    final pinValue = pin ?? currentState.pin;
    final confirmPinValue = confirmPin ?? currentState.confirmPin;

    return usernameValue.trim().isNotEmpty &&
        pinValue.length == 4 &&
        confirmPinValue.length == 4 &&
        pinValue == confirmPinValue;
  }

  // Utility methods
  bool canProceed() {
    return state.isCredentialsValid;
  }

  String getPinDigitAt(int index) {
    if (index < 0 || index >= state.pin.length) return '';
    return state.pin[index];
  }

  String getConfirmPinDigitAt(int index) {
    if (index < 0 || index >= state.confirmPin.length) return '';
    return state.confirmPin[index];
  }

  // Form reset
  void resetForm() {
    state = ApplicantEnrolmentStep3State.initial();
  }

  void clearPins() {
    state = state.copyWith(
      pin: '',
      confirmPin: '',
      pinErrorMessage: null,
      isStep3Valid: false,
    );
  }

  String? _validatePin(String pin, String confirmPin) {
    if (pin.length != 4 || confirmPin.length != 4) {
      return 'PIN must be 4 digits';
    }

    if (pin != confirmPin) {
      return 'PINs do not match';
    }

    return null; // No error
  }
}
