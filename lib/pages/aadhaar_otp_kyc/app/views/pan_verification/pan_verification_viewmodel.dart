import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/providers/aadhaar_otp_kyc_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'pan_verification_state.dart';

class PanVerificationViewModel extends StateNotifier<PanVerificationState> {
  final Ref ref;
  PanVerificationViewModel(this.ref) : super(const PanVerificationState());


  void updatePanNumber(String value) {
    state = state.copyWith(panNumber: value);
  }

  void updateDob(String value) {
    state = state.copyWith(dob: value);
  }

  void selectName(String value) {
    state = state.copyWith(selectedName: value);
  }

  bool isFormValid() {
    return state.panNumber.length == 10 && state.dob.isNotEmpty;
  }

  void handleSubmit() {
    // Call the usecase to submit the form
    state = state.copyWith(isSubmitting: true);
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isSubmitting: false);
      ref.read(aadhaarOtpKycProvider.notifier).goToNextStep();
    });
  }
}
