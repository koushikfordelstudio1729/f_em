import 'package:em_signer_flutter/pages/applicant_application_page/domain/entities/subscriber_agreement_entity.dart';

class SubscriberAgreementState {
  final bool isLoading;
  final List<SubscriberAgreementEntity>? agreements;
  final String? error;
  final bool isAgreed;
  final bool showFullText;
  final bool isSubmitting;
  final int currentAgreement;
  final int totalAgreements;
  final int currentPage;
  final int totalPages;

  SubscriberAgreementState({
    this.isLoading = false,
    this.agreements,
    this.error,
    this.isAgreed = false,
    this.showFullText = false,
    this.isSubmitting = false,
    this.currentAgreement = 1,
    this.totalAgreements = 1,
    this.currentPage = 1,
    this.totalPages = 1,
  });


  SubscriberAgreementState copyWith({
    bool? isLoading,
    List<SubscriberAgreementEntity>? agreements,
    String? error,
    bool? isAgreed,
    bool? showFullText,
    bool? isSubmitting,
    int? currentPage,
    int? currentAgreement,
    int? totalAgreements,
    int? totalPages,
  }) {
    return SubscriberAgreementState(
      isLoading: isLoading ?? this.isLoading,
      agreements: agreements ?? this.agreements,
      error: error,
      isAgreed: isAgreed ?? this.isAgreed,
      showFullText: showFullText ?? this.showFullText,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      currentAgreement: currentAgreement ?? this.currentAgreement,
      totalAgreements: totalAgreements ?? this.totalAgreements,
      totalPages: totalPages ?? this.totalPages,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  String toString() {
    return 'SubscriberAgreementState(currentPage: $currentPage, totalPages: $totalPages, isLoading: $isLoading, )';
  }
}
