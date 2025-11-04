import 'package:em_signer_flutter/commons/components/video_verification/video_recording_flow.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/setup_credentials/setup_credentials_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/viewmodels/aadhaar_otp_kyc_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AadhaarOtpKycViewModel extends StateNotifier<AadhaarOtpKycState> {
  final Ref ref;
  final NavigationService navigationService;
  AadhaarOtpKycViewModel(this.ref, this.navigationService) : super(const AadhaarOtpKycState());

  void goToNextStep() {
    if (state.currentStep < state.totalSteps) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void goToPreviousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void reset() {
    state = const AadhaarOtpKycState();
  }

  bool isCurrentStepValid() {
    switch (state.currentStep) {
      case 4:
        return ref
            .read(setupCredentialsProvider.notifier)
            .isSetupCredentialsValid();
      case 2:
        return true; // OTP screen validation if needed
      case 3:
        return true; // PAN validation if needed
      default:
        return true;
    }
  }

  void onVideoSubmit() {
    // Handle video submission logic
    navigationService.navigateTo('/kyc-application');
  }
}
