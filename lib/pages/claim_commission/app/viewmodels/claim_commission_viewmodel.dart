import 'dart:convert';
import 'dart:io';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/utils/services/navigation_service.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/viewmodels/claim_commission_state.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as path;

class ClaimCommissionViewmodel extends StateNotifier<ClaimCommissionState> {
  final NavigationService _navigationService;
  ClaimCommissionViewmodel(
    this._navigationService,
  ) : super(const ClaimCommissionState()) {
    _initializeData();
  }

  void _initializeData() {
    final mockClaims = _generateMockClaims();
    state = state.copyWith(
      allClaims: mockClaims,
      filteredClaims: mockClaims,
    );
    _updatePagination();
  }

  List<Map<String, dynamic>> _generateMockClaims() {
    return [
      {
        'orderRef': '4673634802',
        'createdDate': '11-04-2035',
        'claimAmount': '1000',
        'balance': '1000',
        'status': 'Rejected',
        'approvedDate': '11-04-2035',
        'remarks': '',
        'paid': false,
        'date': '2024-01-15'
      },
      {
        'orderRef': '2345742658',
        'createdDate': '11-04-2035',
        'claimAmount': 'COD',
        'balance': '08408',
        'status': 'Approved',
        'approvedDate': '11-04-2035',
        'remarks': 'Test',
        'paid': true,
        'date': '2024-01-20'
      },
      {
        'orderRef': '4673634802',
        'createdDate': '07-04-2035',
        'claimAmount': '1000',
        'balance': '',
        'status': 'Approved',
        'approvedDate': '07-04-2035',
        'remarks': 'Test',
        'paid': false,
        'date': '2024-01-18'
      },
      {
        'orderRef': '1249872301',
        'createdDate': '07-04-2035',
        'claimAmount': '400',
        'balance': '',
        'status': 'Approved',
        'approvedDate': '07-04-2035',
        'remarks': '',
        'paid': true,
        'date': '2024-01-22'
      },
      {
        'orderRef': '2345742658',
        'createdDate': '11-04-2035',
        'claimAmount': '800',
        'balance': '08408',
        'status': 'Rejected',
        'approvedDate': '11-04-2035',
        'remarks': 'Test',
        'paid': false,
        'date': '2024-01-25'
      },
      {
        'orderRef': '4673634802',
        'createdDate': '11-04-2035',
        'claimAmount': '1000',
        'balance': '1000',
        'status': 'Rejected',
        'approvedDate': '11-04-2035',
        'remarks': '',
        'paid': false,
        'date': '2024-01-28'
      },
      {
        'orderRef': '2345742658',
        'createdDate': '11-04-2035',
        'claimAmount': 'COD',
        'balance': '08408',
        'status': 'Approved',
        'approvedDate': '11-04-2035',
        'remarks': 'Test',
        'paid': true,
        'date': '2024-01-30'
      },
      {
        'orderRef': '4673634802',
        'createdDate': '07-04-2035',
        'claimAmount': '1000',
        'balance': '',
        'status': 'Approved',
        'approvedDate': '07-04-2035',
        'remarks': 'Test',
        'paid': false,
        'date': '2024-02-01'
      },
      ...List.generate(
          20,
          (index) => {
                'orderRef': '${1000000000 + index}',
                'createdDate':
                    '${(index % 30 + 1).toString().padLeft(2, '0')}-04-2035',
                'claimAmount': '${(index + 1) * 100}',
                'balance': index % 3 == 0 ? '' : '${(index + 1) * 50}',
                'status': index % 2 == 0 ? 'Approved' : 'Rejected',
                'approvedDate':
                    '${(index % 30 + 1).toString().padLeft(2, '0')}-04-2035',
                'remarks': index % 4 == 0 ? 'Test remark' : '',
                'paid': index % 3 == 0,
                'date': '2024-0${(index % 2) + 1}-${(index % 28) + 1}',
              }),
    ];
  }

  void applyFilters(Map<String, dynamic> filters) {
    final filterCount = _calculateActiveFilterCount(filters);
    state = state.copyWith(
      activeFilters: filters,
      activeFilterCount: filterCount,
    );
    _applyFilters();
  }

  void clearFilters() {
    state = state.copyWith(
      activeFilters: {},
      activeFilterCount: 0,
    );
    _applyFilters();
  }

  int _calculateActiveFilterCount(Map<String, dynamic> filters) {
    int count = 0;

    if (filters['date'] != null) {
      final dateFilters = filters['date'] as Map<String, dynamic>;
      final isDateRangeEnabled = dateFilters['isDateRangeEnabled'] ?? false;

      if (isDateRangeEnabled) {
        final fromDate = dateFilters['fromDate'] as String?;
        final toDate = dateFilters['toDate'] as String?;
        if ((fromDate != null && fromDate.isNotEmpty) ||
            (toDate != null && toDate.isNotEmpty)) {
          count++;
        }
      } else {
        final singleDate = dateFilters['singleDate'] as String?;
        if (singleDate != null && singleDate.isNotEmpty) {
          count++;
        }
      }
    }

    if (filters['status'] != null) {
      final statusFilters = filters['status'] as List<String>;
      if (statusFilters.isNotEmpty) {
        count++;
      }
    }

    return count;
  }

  Future<void> loadClaims() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await Future.delayed(const Duration(seconds: 1));

      final claims = _generateMockClaims();

      state = state.copyWith(
        allClaims: claims,
        filteredClaims: claims,
        isLoading: false,
      );

      _updatePagination();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load claims: ${e.toString()}',
      );
    }
  }

  void search(String query) {
    state = state.copyWith(searchQuery: query, currentPage: 1);
    _applyFilters();
  }

  void setItemsPerPage(int items) {
    state = state.copyWith(itemsPerPage: items, currentPage: 1);
    _updatePagination();
  }

  void goToPage(int page) {
    if (page >= 1 && page <= state.totalPages) {
      state = state.copyWith(currentPage: page);
      _updatePagination();
    }
  }

  void nextPage() {
    if (state.currentPage < state.totalPages) {
      goToPage(state.currentPage + 1);
    }
  }

  void previousPage() {
    if (state.currentPage > 1) {
      goToPage(state.currentPage - 1);
    }
  }

  void toggleFilter(String filter) {
    final filters = List<String>.from(state.selectedFilters);
    if (filters.contains(filter)) {
      filters.remove(filter);
    } else {
      filters.add(filter);
    }
    state = state.copyWith(selectedFilters: filters, currentPage: 1);
    _applyFilters();
  }

  void _applyFilters() {
    List<Map<String, dynamic>> filtered = List.from(state.allClaims);

    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      filtered = filtered.where((claim) {
        return claim['orderRef'].toString().toLowerCase().contains(query) ||
            claim['status'].toString().toLowerCase().contains(query) ||
            claim['createdDate'].toString().toLowerCase().contains(query) ||
            claim['approvedDate'].toString().toLowerCase().contains(query);
      }).toList();
    }

    if (state.selectedFilters.isNotEmpty) {
      filtered = filtered.where((claim) {
        return state.selectedFilters.any((filter) {
          switch (filter) {
            case 'Approved':
              return claim['status'] == 'Approved';
            case 'Rejected':
              return claim['status'] == 'Rejected';
            case 'Paid':
              return claim['paid'] == true;
            case 'Unpaid':
              return claim['paid'] == false;
            default:
              return true;
          }
        });
      }).toList();
    }

    if (state.activeFilters['date'] != null) {
      filtered = _applyDateFilter(filtered, state.activeFilters['date']);
    }

    if (state.activeFilters['status'] != null) {
      filtered = _applyStatusFilter(filtered, state.activeFilters['status']);
    }

    state = state.copyWith(filteredClaims: filtered);
    _updatePagination();
  }

  List<Map<String, dynamic>> _applyDateFilter(
    List<Map<String, dynamic>> claims,
    Map<String, dynamic> dateFilters,
  ) {
    final isDateRangeEnabled = dateFilters['isDateRangeEnabled'] ?? false;

    if (isDateRangeEnabled) {
      final fromDate = dateFilters['fromDate'] as String?;
      final toDate = dateFilters['toDate'] as String?;

      return claims.where((claim) {
        final claimDate = claim['date'] as String?;
        if (claimDate == null) return false;

        final claimDateTime = DateTime.tryParse(claimDate);
        if (claimDateTime == null) return false;

        bool passesFromDate = true;
        bool passesToDate = true;

        if (fromDate != null && fromDate.isNotEmpty) {
          final fromDateTime = DateTime.tryParse(fromDate);
          if (fromDateTime != null) {
            passesFromDate = claimDateTime.isAfter(fromDateTime) ||
                claimDateTime.isAtSameMomentAs(fromDateTime);
          }
        }

        if (toDate != null && toDate.isNotEmpty) {
          final toDateTime = DateTime.tryParse(toDate);
          if (toDateTime != null) {
            passesToDate = claimDateTime.isBefore(toDateTime) ||
                claimDateTime.isAtSameMomentAs(toDateTime);
          }
        }

        return passesFromDate && passesToDate;
      }).toList();
    } else {
      final singleDate = dateFilters['singleDate'] as String?;
      if (singleDate != null && singleDate.isNotEmpty) {
        final targetDate = DateTime.tryParse(singleDate);
        if (targetDate != null) {
          return claims.where((claim) {
            final claimDate = claim['date'] as String?;
            if (claimDate == null) return false;

            final claimDateTime = DateTime.tryParse(claimDate);
            if (claimDateTime == null) return false;

            return claimDateTime.year == targetDate.year &&
                claimDateTime.month == targetDate.month &&
                claimDateTime.day == targetDate.day;
          }).toList();
        }
      }
    }

    return claims;
  }

  List<Map<String, dynamic>> _applyStatusFilter(
    List<Map<String, dynamic>> claims,
    List<String> statusFilters,
  ) {
    if (statusFilters.isEmpty) return claims;

    return claims.where((claim) {
      return statusFilters.any((statusFilter) {
        switch (statusFilter) {
          case 'Approved':
            return claim['status'] == 'Approved';
          case 'Rejected':
            return claim['status'] == 'Rejected';
          case 'Paid':
            return claim['paid'] == true;
          case 'Unpaid':
            return claim['paid'] == false;
          default:
            return false;
        }
      });
    }).toList();
  }

  void _updatePagination() {
    final totalItems = state.filteredClaims.length;
    final totalPages =
        totalItems == 0 ? 1 : (totalItems / state.itemsPerPage).ceil();

    int currentPage = state.currentPage;
    if (currentPage > totalPages && totalPages > 0) {
      currentPage = totalPages;
    } else if (currentPage < 1 && totalPages > 0) {
      currentPage = 1;
    }

    final startIndex = (currentPage - 1) * state.itemsPerPage;
    final endIndex = startIndex + state.itemsPerPage;
    final paginatedClaims = state.filteredClaims.sublist(
      startIndex,
      endIndex > totalItems ? totalItems : endIndex,
    );

    state = state.copyWith(
      paginatedClaims: paginatedClaims,
      totalPages: totalPages,
      currentPage: currentPage,
    );
  }

  Future<void> downloadReport() async {
    state = state.copyWith(isLoading: true);

    try {
      await Future.delayed(const Duration(seconds: 1));

      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to download report: ${e.toString()}',
      );
    }
  }

  Future<void> claimCommission() async {
    state = state.copyWith(isLoading: true);

    try {
      await Future.delayed(const Duration(seconds: 2));

      state = state.copyWith(
        isLoading: false,
        unclaimedAmount: 0,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to claim commission: ${e.toString()}',
      );
    }
  }

  void updateClaimAmount(String amount) {
    state = state.copyWith(claimAmount: amount);
  }

  void updateUploadType(String type) {
    state = state.copyWith(uploadType: type);
  }

  void updateInvoiceNumber(String number) {
    state = state.copyWith(invoiceNumber: number);
  }

  void updateUploadedFile(String? fileName) {}

  Future<void> uploadInvoiceFile(BuildContext context) async {
    await _uploadFile(
      documentType: 'invoice',
      allowedExtensions: ['jpg', 'jpeg', 'pdf', 'png'],
      onStart: () {
        state = state.copyWith(isUploadingInvoice: true);
      },
      onSuccess: (document) {
        state = state.copyWith(
          uploadedInvoice: document,
          isUploadingInvoice: false,
        );
      },
      onError: () {
        state = state.copyWith(isUploadingInvoice: false);
      },
      context: context,
    );
  }

  void removeUploadedInvoice() {
    state = state.copyWith(
      clearUploadedInvoice: true,
      isUploadingInvoice: false,
    );
    _removeProgress('invoice');
  }

  Future<void> _uploadFile({
    required String documentType,
    required List<String> allowedExtensions,
    required Function() onStart,
    required Function(EMDocumentEntity) onSuccess,
    required Function() onError,
    required BuildContext context,
  }) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: allowedExtensions,
        allowMultiple: false,
      );
      onStart();

      if (result != null && result.files.single.path != null) {
        final file = File(result.files.single.path!);
        final fileName = result.files.single.name;
        final fileExtension = path.extension(fileName).toLowerCase();

        if (!allowedExtensions.contains(fileExtension.replaceFirst('.', ''))) {
          throw Exception(
              'Invalid file type. Allowed types: ${allowedExtensions.join(', ')}');
        }

        final fileSize = await file.length();
        if (fileSize > 10 * 1024 * 1024) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('File size exceeds 10MB limit'),
              backgroundColor: Colors.red,
            ),
          );
          throw Exception('File size exceeds 10MB limit');
        }

        _updateProgress(documentType, 0.1);

        await _simulateUploadProgress(documentType);

        final fileBytes = await file.readAsBytes();
        final base64Data = base64Encode(fileBytes);

        final document = EMDocumentEntity(
          documentId: DateTime.now().millisecondsSinceEpoch.toString(),
          title: fileName,
          status: "ready",
          createdDate: DateTime.now(),
          fileData: base64Data,
          sectionIndex: 0,
        );

        _updateProgress(documentType, 1.0);

        onSuccess(document);
      } else {
        onError();
      }
    } catch (e) {
      onError();
      state = state.copyWith(
        errorMessage: 'Failed to upload file: ${e.toString()}',
      );
    }
  }

  Future<void> _simulateUploadProgress(String documentType) async {
    for (double progress = 0.2; progress < 1.0; progress += 0.1) {
      await Future.delayed(const Duration(milliseconds: 300));
      _updateProgress(documentType, progress);
    }
  }

  void _updateProgress(String documentType, double progress) {
    final updatedProgressMap = Map<String, double>.from(state.progressMap);
    updatedProgressMap[documentType] = progress;
    state = state.copyWith(progressMap: updatedProgressMap);
  }

  void _removeProgress(String documentType) {
    final updatedProgressMap = Map<String, double>.from(state.progressMap);
    updatedProgressMap.remove(documentType);
    state = state.copyWith(progressMap: updatedProgressMap);
  }

  void toggleTermsAcceptance() {
    state = state.copyWith(isTermsAccepted: !state.isTermsAccepted);
  }

  bool get isFormValid {
    if (state.claimAmount.isEmpty) return false;

    final claimAmountNum = double.tryParse(state.claimAmount);
    if (claimAmountNum == null || claimAmountNum <= 0) return false;

    final eligibleAmountStr =
        state.eligibleAmount.replaceAll('₹', '').replaceAll(',', '');
    final eligibleAmountNum = double.tryParse(eligibleAmountStr);
    if (eligibleAmountNum != null && claimAmountNum > eligibleAmountNum) {
      return false;
    }

    if (state.uploadType == 'Invoice number') {
      if (state.invoiceNumber.isEmpty) return false;
    } else if (state.uploadType == 'Upload invoice') {
      if (state.uploadedInvoice == null) return false;
    }

    if (!state.isTermsAccepted) return false;

    return true;
  }

  Future<void> submitClaimForm() async {
    if (!isFormValid) {
      state = state.copyWith(
          errorMessage:
              'Please fill all required fields and accept terms & conditions');
      return;
    }

    state = state.copyWith(isSubmitting: true, errorMessage: null);

    try {
      await Future.delayed(const Duration(seconds: 2));

      // final formData = {
      //   'claimAmount': state.claimAmount,
      //   'uploadType': state.uploadType,
      //   'invoiceNumber':
      //       state.uploadType == 'Invoice number' ? state.invoiceNumber : null,
      //   'uploadedFile': state.uploadType == 'Upload invoice'
      //       ? state.uploadedInvoice?.title
      //       : null,
      //   'uploadedFileData': state.uploadType == 'Upload invoice'
      //       ? state.uploadedInvoice?.fileData
      //       : null,
      //   'accountNumber': state.accountNumber,
      //   'ifscCode': state.ifscCode,
      //   'beneficiaryName': state.beneficiaryName,
      // };

      _navigationService.navigateTo('/claim-commission-report-page');

      state = state.copyWith(
        isSubmitting: false,
        claimAmount: '',
        invoiceNumber: '',
        clearUploadedInvoice: false,
        isTermsAccepted: false,
      );
    } catch (e) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: 'Failed to submit claim: ${e.toString()}',
      );
    }
  }
}

final itemsPerPageOptions = [5, 10, 20, 50];

final filterOptions = ['Approved', 'Rejected', 'Paid', 'Unpaid'];
