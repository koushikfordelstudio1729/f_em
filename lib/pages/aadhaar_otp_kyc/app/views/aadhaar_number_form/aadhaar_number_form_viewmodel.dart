import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/providers/aadhaar_otp_kyc_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'aadhaar_number_form_state.dart';

class AadhaarNumberFormViewModel extends StateNotifier<AadhaarNumberFormState> {
  final Ref ref;
  AadhaarNumberFormViewModel(this.ref) : super(const AadhaarNumberFormState());

  void updateAadhaarNumber(String value) {
    state = state.copyWith(
      aadhaarNumber: value,
      isButtonEnabled: value.length == 12,
    );
  }

  void submit() {
    // You can call Usecase
    print('OTP requested for Aadhaar: ${state.aadhaarNumber}');
    final parentViewModel = ref.read(aadhaarOtpKycProvider.notifier);

    state = state.copyWith(isRequesting: true);
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isRequesting: false);
      parentViewModel.goToNextStep();
    });

  }
}
