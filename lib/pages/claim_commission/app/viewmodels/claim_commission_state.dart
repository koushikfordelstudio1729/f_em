import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';

class ClaimCommissionState {
  final bool isLoading;
  final List<Map<String, dynamic>> allClaims;
  final List<Map<String, dynamic>> filteredClaims;
  final List<Map<String, dynamic>> paginatedClaims;
  final String searchQuery;
  final int currentPage;
  final int itemsPerPage;
  final int totalPages;
  final String? errorMessage;
  final List<String> selectedFilters;
  final double unclaimedAmount;
  final String claimAmount;
  final String uploadType;
  final String invoiceNumber;
  final bool isTermsAccepted;
  final bool isSubmitting;
  final EMDocumentEntity? uploadedInvoice;
  final bool isUploadingInvoice;
  final Map<String, double> progressMap;
  final String accountNumber;
  final String ifscCode;
  final String beneficiaryName;
  final String eligibleAmount;
  final String partnerId;
  final String partnerName;
  final Map<String, dynamic> activeFilters;
  final int activeFilterCount;

  const ClaimCommissionState({
    this.isLoading = false,
    this.allClaims = const [],
    this.filteredClaims = const [],
    this.paginatedClaims = const [],
    this.searchQuery = '',
    this.currentPage = 1,
    this.itemsPerPage = 10,
    this.totalPages = 0,
    this.errorMessage,
    this.selectedFilters = const [],
    this.unclaimedAmount = 69400.0,
    this.claimAmount = '',
    this.uploadType = 'Invoice number',
    this.invoiceNumber = '',
    this.isTermsAccepted = false,
    this.isSubmitting = false,
    this.uploadedInvoice,
    this.isUploadingInvoice = false,
    this.progressMap = const {},
    this.accountNumber = '00040500277',
    this.ifscCode = 'SBIN00040500277',
    this.beneficiaryName = 'Rajiv S. Kakati',
    this.eligibleAmount = '₹34382',
    this.partnerId = '12005678',
    this.partnerName = 'Rajiv S. Kakati',
    this.activeFilters = const {},
    this.activeFilterCount = 0,
  });

  ClaimCommissionState copyWith({
    bool? isLoading,
    List<Map<String, dynamic>>? allClaims,
    List<Map<String, dynamic>>? filteredClaims,
    List<Map<String, dynamic>>? paginatedClaims,
    String? searchQuery,
    int? currentPage,
    int? itemsPerPage,
    int? totalPages,
    String? errorMessage,
    List<String>? selectedFilters,
    double? unclaimedAmount,
    String? claimAmount,
    String? uploadType,
    String? invoiceNumber,
    bool? isTermsAccepted,
    bool? isSubmitting,
    EMDocumentEntity? uploadedInvoice,
    bool? isUploadingInvoice,
    Map<String, double>? progressMap,
    bool clearUploadedInvoice = false,
    String? accountNumber,
    String? ifscCode,
    String? beneficiaryName,
    String? eligibleAmount,
    String? partnerId,
    String? partnerName,
    Map<String, dynamic>? activeFilters,
    int? activeFilterCount,
  }) {
    return ClaimCommissionState(
      isLoading: isLoading ?? this.isLoading,
      allClaims: allClaims ?? this.allClaims,
      filteredClaims: filteredClaims ?? this.filteredClaims,
      paginatedClaims: paginatedClaims ?? this.paginatedClaims,
      searchQuery: searchQuery ?? this.searchQuery,
      currentPage: currentPage ?? this.currentPage,
      itemsPerPage: itemsPerPage ?? this.itemsPerPage,
      totalPages: totalPages ?? this.totalPages,
      errorMessage: errorMessage,
      selectedFilters: selectedFilters ?? this.selectedFilters,
      unclaimedAmount: unclaimedAmount ?? this.unclaimedAmount,
      claimAmount: claimAmount ?? this.claimAmount,
      uploadType: uploadType ?? this.uploadType,
      invoiceNumber: invoiceNumber ?? this.invoiceNumber,
      isTermsAccepted: isTermsAccepted ?? this.isTermsAccepted,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      uploadedInvoice: clearUploadedInvoice
          ? null
          : (uploadedInvoice ?? this.uploadedInvoice),
      isUploadingInvoice: isUploadingInvoice ?? this.isUploadingInvoice,
      progressMap: progressMap ?? this.progressMap,
      accountNumber: accountNumber ?? this.accountNumber,
      ifscCode: ifscCode ?? this.ifscCode,
      beneficiaryName: beneficiaryName ?? this.beneficiaryName,
      eligibleAmount: eligibleAmount ?? this.eligibleAmount,
      partnerId: partnerId ?? this.partnerId,
      partnerName: partnerName ?? this.partnerName,
      activeFilters: activeFilters ?? this.activeFilters,
      activeFilterCount: activeFilterCount ?? this.activeFilterCount,
    );
  }
}
