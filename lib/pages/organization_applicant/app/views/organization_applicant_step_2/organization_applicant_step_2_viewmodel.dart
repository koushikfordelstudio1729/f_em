import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/providers/organization_applicant_provider.dart';
import 'package:em_signer_flutter/pages/organization_applicant/app/views/organization_applicant_step_2/widget/dsc_applicant_verification_bottom_sheet.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'organization_applicant_step_2_state.dart';

class OrganizationApplicantStepTwoViewModel
    extends StateNotifier<OrganizationApplicantStepTwoState> {
  final Ref ref;
  final NavigationService navigationService;
  OrganizationApplicantStepTwoViewModel(
    this.ref,
    this.navigationService,
  ) : super(const OrganizationApplicantStepTwoState());

  void updatePin(String value) {
    state = state.copyWith(pin: value, pinError: '');
  }

  void toggleObscurePin() {
    state = state.copyWith(obscurePin: !state.obscurePin);
  }

  void resetPin() {
    state = state.copyWith(pin: '', pinError: '');
  }

  void submitPin() {
    // Add your OTP retrieval logic here
    state = state.copyWith(isSubmiting: true);
    final parentViewModel = ref.read(organizationApplicantProvider.notifier);

    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isSubmiting: false);
      if (state.pin == '1234') {
        navigationService.openBottomSheet(
            DscApplicantVerificationBottomSheet(
              onPressed: parentViewModel.goToNextStep,
            ),
            enableTapToClose: false);
      } else {
        state =
            state.copyWith(pinError: 'Invalid PIN. Enter correct PIN again');
      }
    });
  }
}
