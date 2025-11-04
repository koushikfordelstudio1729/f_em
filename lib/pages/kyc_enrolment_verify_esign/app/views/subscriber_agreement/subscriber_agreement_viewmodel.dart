import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/usecases/Get_subscriber_agreement_usecase.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/usecases/submit_subscriber_agreement_usecase.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/providers/kyc_enrolment_verify_esign_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'subscriber_agreement_state.dart';

class SubscriberAgreementViewmodel
    extends StateNotifier<SubscriberAgreementState> {
  final GetSubscriberAgreementUseCase _getAgreementUseCase;
  final SubmitSubscriberAgreementUsecase _submitAgreementUseCase;
  final NavigationService _navigationService;
  Ref ref;

  SubscriberAgreementViewmodel(
    this._getAgreementUseCase,
    this._submitAgreementUseCase,
    this._navigationService,
    this.ref,
  ) : super(SubscriberAgreementState());

  Future<void> fetchAgreements() async {
    state = state.copyWith(isLoading: true, error: null, isAgreed: false);

    try {
      final agreements = await _getAgreementUseCase();
      state = state.copyWith(
        isLoading: false,
        agreements: agreements,
        totalAgreements: agreements.length,
        currentAgreement: 1,
        totalPages:
            agreements.isNotEmpty ? agreements[0].base64Pages.length : 0,
        currentPage: 1,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  void toggleAgreement() {
    state = state.copyWith(isAgreed: !state.isAgreed);
  }

  void toggleReadMore() {
    state = state.copyWith(showFullText: !state.showFullText);
  }

  void handlePageDown() {
    if (state.currentPage < state.totalPages) {
      state = state.copyWith(currentPage: state.currentPage + 1);
    }
  }

  void handleBack() {
    if (state.currentAgreement > 1) {
      state = state.copyWith(currentAgreement: state.currentAgreement - 1);
      return;
    }
    _navigationService.navigateTo('/kyc-application');
  }

  void handleCancel() {
    if (state.currentPage > 1) {
      state = state.copyWith(currentPage: state.currentPage - 1);
      return;
    }
    _navigationService.navigateTo('/kyc-application');
  }

  void submitAgreement() async {
    debugPrint(
        '📋 submitAgreement called - currentAgreement: ${state.currentAgreement}, totalAgreements: ${state.totalAgreements}');

    if (state.currentAgreement < state.totalAgreements) {
      // Move to next agreement
      final nextAgreementIndex = state.currentAgreement;
      debugPrint('📋 Moving to next agreement: ${state.currentAgreement + 1}');
      state = state.copyWith(
        currentAgreement: state.currentAgreement + 1,
        totalPages: state.agreements![nextAgreementIndex].base64Pages.length,
        currentPage: 1,
        isAgreed: false,
        isSubmitting: false,
        showFullText: false,
      );
      return;
    }

    // All agreements completed, move to next step
    debugPrint('✅ All agreements completed, moving to next step');

    // Set submitting state
    state = state.copyWith(isSubmitting: true);

    try {
      debugPrint('🔄 Getting parent viewmodel reference...');

      // Try to get the parent viewmodel with explicit provider access
      final parentViewModel =
          ref.read(kycEnrolmentVerifyEsignProvider.notifier);
      debugPrint('✅ Got parent viewmodel: $parentViewModel');

      // Call goToNextStep
      debugPrint('📞 Calling parentViewModel.goToNextStep()...');
      parentViewModel.goToNextStep();
      debugPrint('✅ Called parentViewModel.goToNextStep() successfully');
    } catch (e, stackTrace) {
      debugPrint('❌ Error in submitAgreement: $e');
      debugPrint('📚 Stack trace: $stackTrace');
    } finally {
      state = state.copyWith(isSubmitting: false);
    }
  }

  // Handles the download action for the agreement
  void handleDownlaod() {
    debugPrint('Download action triggered');
    // TODO: Implement download logic here
  }

  // Handles the merge action for the agreement
  void handleMerge() {
    debugPrint('Merge action triggered');
    // TODO: Implement merge logic here
  }

  @override
  void dispose() {
    super.dispose();
  }

  void reset() {
    state = SubscriberAgreementState();
  }
}
