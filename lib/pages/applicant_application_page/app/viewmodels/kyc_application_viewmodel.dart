import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/viewmodels/kyc_application_state.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/usecases/verify_esign_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class KycApplicationViewmodel extends StateNotifier<KycApplicationState>
    with ResettableNotifier<KycApplicationState> {
  final GetVerifyESignUseCase _getVerifyESignUseCase;

  KycApplicationViewmodel(
    this._getVerifyESignUseCase,
  ) : super(KycApplicationState());

  Future<void> verifyESign() async {
    state = state.copyWith(isLoading: true);

    final response = await _getVerifyESignUseCase.call();
    state = state.copyWith(
      isLoading: false,
      applications: [response],
      isPasswordSet: response.isPasswordSet,
    );

    final defaultExpandedIds = response.sections.map((s) => s.id).toSet();
    state = state.copyWith(
      applications: [response],
      expandedSectionIds: defaultExpandedIds,
    );

    print('KYC Application loaded: ${response.isPasswordSet}');
  }

  void toggleSectionExpanded(String sectionId) {
    final expanded = state.expandedSectionIds.contains(sectionId);
    final updatedExpandedSet = {...state.expandedSectionIds};

    if (expanded) {
      updatedExpandedSet.remove(sectionId);
    } else {
      updatedExpandedSet.add(sectionId);
    }

    state = state.copyWith(expandedSectionIds: updatedExpandedSet);
  }

  void changeTab(int index) {
    state = state.copyWith(selectedTabIndex: index);
  }

  void onDocumentSigned() {
    state = state.copyWith(isDocumentSigned: true);
  }

  void setPassword(String password, String confirmPassword) {
    if (password != confirmPassword) {
      state = state.copyWith(passwordError: 'Passwords do not match');
      return;
    }

    state = state.copyWith(
      isPasswordSet: true,
      showSuccessDialog: true,
      passwordError: null,
    );
  }

  void closeSuccessDialog() {
    state = state.copyWith(showSuccessDialog: false);
  }

  @override
  void reset() {
    state = KycApplicationState();
  }
}
