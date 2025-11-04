import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/providers/aadhaar_otp_kyc_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'setup_credentials_state.dart';

class SetupCredentialsViewModel extends StateNotifier<SetupCredentialsState> {
  final NavigationService navigationService;
  final Ref ref;
  SetupCredentialsViewModel(
    this.navigationService,
    this.ref
  ) : super(const SetupCredentialsState());

  Future<void> init() async {
    state = state.copyWith(isLoading: true);
    await loadData();
    state = state.copyWith(isLoading: false);
  }

  Future<void> loadData() async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    // Load data (mock or real API data)
    state = state.copyWith(
      productName: 'Class 3 - General 2 years',
      applicationId: '3557016008',
      applicantName: 'Rajiv S. Kakati',
      mobile: '841 231',
      emailId: 'raj**com',
      pan: 'AAA**34A',
      dob: 'xx/xx/1992',
    );
  }

  void updateSetupUsername(String username) {
    state = state.copyWith(setupUsername: username);
  }

  void updateSetupPin(String pin) {
    state = state.copyWith(setupPin: pin);
  }

  void updateConfirmPin(String confirmPin) {
    state = state.copyWith(confirmPin: confirmPin);
  }

  bool isValid() {
    return state.setupUsername.trim().isNotEmpty &&
        state.setupPin.length == 4 &&
        state.confirmPin.length == 4 &&
        state.setupPin == state.confirmPin;
  }
  void handleSubmit() {
    final parentViewModel = ref.read(aadhaarOtpKycProvider.notifier);
    // Call the usecase to submit the form
    state = state.copyWith(isSubmitting: true);
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isSubmitting: false);
      parentViewModel.goToNextStep();
    });
  }

  void reset() {
    state = const SetupCredentialsState();
  }
}
