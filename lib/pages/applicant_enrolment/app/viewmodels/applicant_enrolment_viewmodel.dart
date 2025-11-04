import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'applicant_enrolment_state.dart';

class ApplicantEnrolmentViewModel
    extends StateNotifier<ApplicantEnrolmentState> {
  final NavigationService _navigationService;
  ApplicantEnrolmentViewModel(
    this._navigationService,
  ) : super(const ApplicantEnrolmentState());

  void goToNextStep() {
    if (state.currentStep == 4) {
      _navigationService.go('/kyc-application');
      return;
    }
    if (state.currentStep < 4) {
      state = state.copyWith(currentStep: state.currentStep + 1);
    }
  }

  void goToPreviousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
  }

  void reset() {
    state = const ApplicantEnrolmentState();
  }

  void setStep1Data(Map<String, dynamic> data) {
    state = state.copyWith(
      pan: data['pan'] ?? '',
      fullName: data['fullName'] ?? '',
      organizationDepartment: data['organizationDepartment'] ?? '',
      employeeId: data['employeeId'] ?? '',
      mobileNumber: data['mobileNumber'] ?? '',
      emailId: data['emailId'] ?? '',
      dateOfBirth: data['dateOfBirth'] ?? '',
      gender: data['gender'] ?? '',
    );
  }

  void setStep3Credentials(String username, String pin) {
    state = state.copyWith(username: username, pin: pin);
  }
}
