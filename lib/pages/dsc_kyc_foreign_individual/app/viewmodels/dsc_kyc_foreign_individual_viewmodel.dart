import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/setup_credentials/setup_credentials_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_otp_kyc/app/viewmodels/aadhaar_otp_kyc_state.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/viewmodels/dsc_kyc_foreign_individual_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DscKycForeignIndividualViewmodel extends StateNotifier<DscKycForeignIndividualState> {
  final Ref ref;
  final NavigationService navigationService;
  DscKycForeignIndividualViewmodel(this.ref, this.navigationService) : super(const DscKycForeignIndividualState());

  void goToNextStep() {
    // Debug: Print current and next step
    print('Current Step: ${state.currentStep}');
    if (state.currentStep < state.totalSteps) {
      state = state.copyWith(currentStep: state.currentStep + 1);
      print('Moved to Step: ${state.currentStep}');
    } else {
      print('Already at last step');
    }
  }

  void goToPreviousStep() {
    if (state.currentStep > 1) {
      state = state.copyWith(currentStep: state.currentStep - 1);
    }
    navigationService.goBack();
  }

  void reset() {
    state = const DscKycForeignIndividualState();
  }

  bool isCurrentStepValid() {
    // switch (state.currentStep) {
    //   case 4:
    //     return ref
    //         .read(setupCredentialsProvider.notifier)
    //         .isSetupCredentialsValid();
    //   case 2:
    //     return true; // OTP screen validation if needed
    //   case 3:
    //     return true; // PAN validation if needed
    //   default:
        return true;
    // }
  }
}
