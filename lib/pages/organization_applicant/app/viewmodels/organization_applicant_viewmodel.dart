import 'package:em_signer_flutter/pages/organization_applicant/domain/entities/organization_applicant_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'organization_applicant_state.dart';

class OrganizationApplicantViewmodel
    extends StateNotifier<OrganizationApplicantState> {
  final Ref ref;
  final NavigationService navigationService;

  OrganizationApplicantViewmodel({
    required this.ref,
    required this.navigationService,
  }) : super(const OrganizationApplicantState());

  Future<void> initialized() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(seconds: 1));
    // Call Fetch usecase
    state = state.copyWith(
        applicantEntity: const OrganizationApplicantEntity(
      name: 'Rajiv S. Kakati',
      email: 'rajiv.k@emudhra.com',
      mobile: '+91 84119 87231',
      productName: 'EM Signer',
      applicationId: '1234567890',
      organisationName: 'EMUDHRA',
      organisationUnit: 'EMUDHRA',
      pan: '123456',
      dateOfBirth: '1990-01-01',
      employeeId: '123456',
    ));
    state = state.copyWith(isLoading: false);
  }

  void goToNextStep() {
    if (state.currentPage < state.totalSteps) {
      state = state.copyWith(currentPage: state.currentPage + 1);
    }
  }

  void goToPreviousStep() {
    if (state.currentPage > 1) {
      state = state.copyWith(currentPage: state.currentPage - 1);
    }
  }

  void setLoading(bool loading) {
    state = state.copyWith(isLoading: loading);
  }
}
