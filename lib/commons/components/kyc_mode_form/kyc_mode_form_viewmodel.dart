import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'kyc_mode_form_state.dart';

class KycModeFormViewModel extends StateNotifier<KycModeFormState> {
  final NavigationService navigationService;
  Ref ref;
  KycModeFormViewModel(this.navigationService, this.ref)
      : super(const KycModeFormState());

  void setKycData({
    required String mobileNumber,
    required String email,
    required VoidCallback onEdit,
  }) {
    state = state.copyWith(
      mobileNumber: mobileNumber,
      email: email,
      onEdit: onEdit,
    );
  }

  void selectMode(String id) {
    state = state.copyWith(selectedMode: id);
  }

  void onBackPressed() {
    navigationService.navigateTo('/home');
  }

  String get getButtonText {
    switch (state.selectedMode) {
      case 'aadhaar_otp':
        return 'Authenticate with Aadhaar OTP';
      case 'aadhaar_faceauth':
        return 'Authenticate with Aadhaar FaceAuth';
      case 'aadhaar_offline':
        return 'Authenticate with Aadhaar Offline XML';
      case 'pan':
        return 'Authenticate with PAN';
      default:
        return 'Authenticate';
    }
  }

  void handleAuthentication() {
    switch (state.selectedMode!) {
      case 'aadhaar_otp':
        navigationService.go('/aadhaar-ekyc-otp-page');
        break;
      case 'aadhaar_faceauth':
        break;
      case 'aadhaar_offline':
        navigationService.go('/aadhaar-ekyc-offline-xml-page');
        break;
      case 'pan':
        break;
      default:
        break;
    }
  }
}
