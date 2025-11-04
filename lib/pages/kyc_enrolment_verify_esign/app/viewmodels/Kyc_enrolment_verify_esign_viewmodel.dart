import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/viewmodels/kyc_enrolment_verify_esign_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class KycEnrolmentVerifyEsignViewmodel
    extends StateNotifier<KycEnrolmentVerifyEsignState> {
  Ref ref;
  final NavigationService navigationService;

  KycEnrolmentVerifyEsignViewmodel({
    required this.ref,
    required this.navigationService,
  }) : super(const KycEnrolmentVerifyEsignState());

  @override
  void dispose() {
    super.dispose();
  }

  void reset() {
    state = const KycEnrolmentVerifyEsignState();
  }

  void goToNextStep() {
    if (state.currentStep < state.totalSteps) {
      final newStep = state.currentStep + 1;
      state = KycEnrolmentVerifyEsignState(
        currentStep: newStep,
        totalSteps: state.totalSteps,
        isLoading: state.isLoading,
      );
    } else {
      navigationService.navigateTo('/kyc-application');
    }
  }

  void goToPreviousStep() {
    if (state.currentStep > 1) {
      final newStep = state.currentStep - 1;
      state = state.copyWith(currentStep: newStep);
      return;
    }

    navigationService.navigateTo('/kyc-application');
  }

  void goToStep(int step) {
    if (step >= 1 && step <= state.totalSteps) {
      state = state.copyWith(currentStep: step);
    }
  }

  bool isCurrentStepValid() {
    // Add validation logic here if needed
    return true;
  }
}
