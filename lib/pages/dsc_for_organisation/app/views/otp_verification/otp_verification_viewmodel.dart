import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'otp_verification_state.dart';

class OtpVerificationViewModel extends StateNotifier<OtpVerificationState> {
  OtpVerificationViewModel() : super(OtpVerificationState.initial());

  void updateUsername(String username) {
    String? error;
    if (username.isEmpty) {
      error = 'Username is required';
    } else if (username.length < 3) {
      error = 'Username must be at least 3 characters';
    }

    state = state.copyWith(
      username: username,
      usernameError: error,
    );
    _updateFormValidity();
  }

  void updatePin(String pin) {
    String? pinError;
    String? confirmPinError;
    bool hasPinMismatch = false;

    if (pin.isNotEmpty && pin.length != 4) {
      pinError = 'PIN must be 4 digits';
    }

    if (pin.length == 4 && state.confirmPin.length == 4) {
      if (pin != state.confirmPin) {
        confirmPinError = 'PINs do not match';
        hasPinMismatch = true;
      } else {
        confirmPinError = null;
        hasPinMismatch = false;
      }
    }

    state = state.copyWith(
      pin: pin,
      pinError: pinError,
      confirmPinError: confirmPinError,
      hasPinMismatch: hasPinMismatch,
    );
    _updateFormValidity();
  }

  void updateConfirmPin(String confirmPin) {
    String? error;
    bool hasPinMismatch = false;

    if (confirmPin.isNotEmpty && confirmPin.length != 4) {
      error = 'PIN must be 4 digits';
    }

    if (confirmPin.length == 4 && state.pin.length == 4) {
      if (confirmPin != state.pin) {
        error = 'PINs do not match';
        hasPinMismatch = true;
      } else {
        error = null;
        hasPinMismatch = false;
      }
    }

    state = state.copyWith(
      confirmPin: confirmPin,
      confirmPinError: error,
      hasPinMismatch: hasPinMismatch,
    );
    _updateFormValidity();
  }

  void togglePinVisibility() {
    state = state.copyWith(showPin: !state.showPin);
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }

  void _updateFormValidity() {
    bool isValid = _isFormValid();
    state = state.copyWith(isFormValid: isValid);
  }

  bool _isFormValid() {
    return state.username.isNotEmpty &&
        state.username.length >= 3 &&
        state.usernameError == null &&
        state.pin.length == 4 &&
        state.confirmPin.length == 4 &&
        state.pin == state.confirmPin &&
        !state.hasPinMismatch;
  }
}
