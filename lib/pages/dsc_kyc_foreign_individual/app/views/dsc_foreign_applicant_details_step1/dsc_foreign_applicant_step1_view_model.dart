import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/providers/dsc_kyc_foreign_individual_provider.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_details_step1/widgets/dsc_foreign_applicant_bottomsheet.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/domain/entities/applicant_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dsc_foreign_applicant_step1_state.dart';

class DscForeignApplicantStep1ViewModel
    extends StateNotifier<DscForeignApplicantStep1State> {

  Ref ref;
  final NavigationService navigationService;

  DscForeignApplicantStep1ViewModel(this.ref, this.navigationService)
      : super(DscForeignApplicantStep1State.initial()) {
    loadApplicantData();
  }

  Future<void> loadApplicantData() async {
    state = state.copyWith(isLoading: true);

    await Future.delayed(const Duration(seconds: 2));

    const mockApplicant = ApplicantEntity(
      name: 'Rajiv S. Kakati',
      email: 'rajiv.k@emudhra.com',
      gender: 'Male',
      pan: 'AACFI1234D',
      dob: '14 August, 2022',
      address: '1234 Elm Street, Apt 5B, Los Angeles',
      state: 'California',
      country: 'United States',
      pin: '90017',
      mobile: '3453453453',
    );

    state = state.copyWith(isLoading: false, applicant: mockApplicant);
  }

  void updateMobile(String mobile) {
    final updated = state.applicant.copyWith(mobile: mobile);
    state = state.copyWith(applicant: updated);
  }

  void onSubmit() {
    final parentViewModel = ref.read(dscKycForeignIndividualProvider.notifier);
    parentViewModel.goToNextStep();
  }

  bool isFormValid() { 
    return MobileValidator.isValid(state.applicant.mobile);
  }
}
