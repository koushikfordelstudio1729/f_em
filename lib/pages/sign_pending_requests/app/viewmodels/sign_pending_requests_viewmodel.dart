import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/custom_authentication/app/views/widgets/select_authentication_mode_bottomsheet.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/widgets/sign_from_options_buttomsheet.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/app/views/widgets/sign_pending_request_buttom_sheet.dart';
import 'package:em_signer_flutter/pages/sign_pending_requests/domain/entities/sign_pending_request_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'sign_pending_requests_state.dart';

class SignPendingRequestsViewModel
    extends StateNotifier<SignPendingRequestsState> {
  final NavigationService _navigationService;

  SignPendingRequestsViewModel(
    this._navigationService,
  ) : super(const SignPendingRequestsState(requests: [])) {
    fetchRequests();
  }
  @override
  void dispose() {
    state = const SignPendingRequestsState(requests: []);
    super.dispose();
  }
  Future<void> fetchRequests() async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await Future.delayed(const Duration(seconds: 1)); // simulate network

      final dummyData = List.generate(5, (index) {
        return SignPendingRequestEntity(
          id: 'req_$index',
          title: 'Mobile PKI Demo Application',
          author: index % 2 == 0 ? 'Rajiv Kakati' : 'Amit Sharma',
          timestamp: DateTime(2024, 5, 23, 12, 30, 21),
          txnId: '12456789341${index}8',
          status: index % 2 == 0 ? 'Initiated' : 'Reviewed',
        );
      });

      state = state.copyWith(requests: dummyData, isLoading: false);
    } catch (e) {
      state = state.copyWith(error: e.toString(), isLoading: false);
    }
  }

  void filterByReviewedBy(String reviewedBy) {
    state = state.copyWith(selectedReviewedBy: reviewedBy);
    // Apply filtering logic here if needed
  }

  void filterByInitiatedBy(String initiatedBy) {
    state = state.copyWith(selectedInitiatedBy: initiatedBy);
    // Apply filtering logic here if needed
  }

  void onTapSignPendingRequest(SignPendingRequestEntity request) {
    state = state.copyWith(selectedRequest: request);
    _navigationService.openBottomSheet(
      const SignPendingRequestButtomSheet(),
      enableTapToClose: !state.isSigning,
    );
  }

  void onEditSignPendingRequest(SignPendingRequestEntity request) {
    // @Todo: Implement logic to edit the request
  }

  // @Todo: remove the flow test code
  bool isFirstTime = true;
  void onButtomSheetSign({required BuildContext context}) {
    state = state.copyWith(isSigning: true);
    // Simulate signing process
    Future.delayed(const Duration(seconds: 1), () {
      state = state.copyWith(isSigning: false);
      // @Todo: there are two flows
      _navigationService.goBack();
      if (isFirstTime) {
        isFirstTime = false;
        _navigationService.goBack();
        _navigationService.openBottomSheet(
          SignFromOptionsBottomSheet(
            onPKI: () {
              _navigationService.goBack();
              _navigationService.openBottomSheet(
                const SelectAuthenticationModeBottomsheet(),
              );
            },
            onTOTP: () {},
            onSMS: () {},
          ),
        );
      } else {
        _navigationService.go('/authenticate-for-esign');
      }
    });
  }

  void onButtomSheetClose() {
    _navigationService.goBack();
  }
}
