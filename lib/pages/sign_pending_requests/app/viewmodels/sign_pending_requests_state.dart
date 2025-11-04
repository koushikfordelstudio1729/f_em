import 'package:em_signer_flutter/pages/sign_pending_requests/domain/entities/sign_pending_request_entity.dart';

class SignPendingRequestsState {
  final List<SignPendingRequestEntity> requests;
  final SignPendingRequestEntity? selectedRequest;
  final bool isLoading;
  final bool isSigning;
  final String? error;

  final String? selectedReviewedBy;
  final String? selectedInitiatedBy;

  const SignPendingRequestsState({
    required this.requests,
    this.selectedRequest,
    this.isLoading = false,
    this.isSigning = false,
    this.error,
    this.selectedReviewedBy,
    this.selectedInitiatedBy,
  });

  SignPendingRequestsState copyWith({
    List<SignPendingRequestEntity>? requests,
    SignPendingRequestEntity? selectedRequest,
    bool? isLoading,
    bool? isSigning,
    String? error,
    String? selectedReviewedBy,
    String? selectedInitiatedBy,
  }) {
    return SignPendingRequestsState(
      requests: requests ?? this.requests,
      selectedRequest: selectedRequest ?? this.selectedRequest,
      isLoading: isLoading ?? this.isLoading,
      isSigning: isSigning ?? this.isSigning,
      error: error ?? this.error,
      selectedReviewedBy: selectedReviewedBy ?? this.selectedReviewedBy,
      selectedInitiatedBy: selectedInitiatedBy ?? this.selectedInitiatedBy,
    );
  }
}
