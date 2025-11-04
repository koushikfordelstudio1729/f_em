import 'package:em_signer_flutter/pages/enable_t_otp/app/viewmodels/enable_t_otp_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EnableTOtpViewModel extends StateNotifier<EnableTOtpState> {
  EnableTOtpViewModel() : super(const EnableTOtpState());

  void setTotpCode(String code) {
    state = state.copyWith(totpCode: code);
  }

  void setUniqueCode(String code) {
    state = state.copyWith(uniqueCode: code);
  }

  void setStatus(EnableTOtpStatus status) {
    state = state.copyWith(status: status);
  }

  void setErrorMessage(String? message) {
    state = state.copyWith(errorMessage: message);
  }

  bool isFormValid() {
    return state.totpCode.length == 4;
  }

  void updateTotpCode(String value) {
    if (value.length > 4) {
      value = value.substring(0, 4); // Limit to 4 characters
    }
    state = state.copyWith(totpCode: value);
  }
}