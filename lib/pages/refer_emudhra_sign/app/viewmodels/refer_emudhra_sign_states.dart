import 'package:em_signer_flutter/commons/components/textfield/utilities/email_validator.dart';
import 'package:em_signer_flutter/commons/components/textfield/utilities/mobile_validator.dart';

class ReferEmudhraSignStates {
  final String? customerName;
  final String? emailAddress;
  final String? mobileNumber;
  final bool isLoading;
  final bool isSubmitting;
  final bool isResendingEmail;
  final List<Map<String, dynamic>> customers;
  final List<Map<String, dynamic>> filteredCustomers;
  final List<Map<String, dynamic>> paginatedCustomers;
  final String searchQuery;
  final String selectedFilter;
  final int currentPage;
  final int itemsPerPage;
  final int totalPages;
  final int totalItems;
  final String? nameError;
  final String? emailError;
  final String? mobileError;
  final bool isFormSubmitted;
  final bool showSuccessBottomSheet;
  final Map<String, dynamic> activeFilters;
  final int activeFilterCount;

  ReferEmudhraSignStates({
    this.customerName,
    this.emailAddress,
    this.mobileNumber,
    this.isLoading = false,
    this.isSubmitting = false,
    this.isResendingEmail = false,
    this.customers = const [],
    this.filteredCustomers = const [],
    this.paginatedCustomers = const [],
    this.searchQuery = '',
    this.selectedFilter = 'All',
    this.currentPage = 1,
    this.itemsPerPage = 10,
    this.totalPages = 0,
    this.totalItems = 0,
    this.nameError,
    this.emailError,
    this.mobileError,
    this.isFormSubmitted = false,
    this.showSuccessBottomSheet = false,
    this.activeFilters = const {},
    this.activeFilterCount = 0,
  });

  factory ReferEmudhraSignStates.initial() {
    const initialCustomers = [
      {
        'name': 'Saroj',
        'status': 'Sent',
        'email': 'Ravishankarp@gmail.com',
        'phone': '9836764775',
        'date': '2024-01-15'
      },
      {
        'name': 'Saroj Kumar Bhaw...',
        'status': 'Accepted',
        'email': 'Sarojkumarb@gmail.com',
        'phone': '7364247899',
        'date': '2024-01-20'
      },
      {
        'name': 'Vishnesh',
        'status': 'Sent',
        'email': 'Vishneshg@gmail.com',
        'phone': '9986420334',
        'date': '2024-01-18'
      },
      {
        'name': 'Prakruti',
        'status': '',
        'email': 'Prakrutis@gmail.com',
        'phone': '9836764775',
        'date': '2024-01-22'
      },
      {
        'name': 'Prakruti',
        'status': '',
        'email': 'Prakrutis@gmail.com',
        'phone': '7364247899',
        'date': '2024-01-25'
      },
      {
        'name': 'Jayesh Sai',
        'status': '',
        'email': 'Jayeshsaip@gmail.com',
        'phone': '7364247899',
        'date': '2024-01-28'
      },
      {
        'name': 'Saroj',
        'status': '',
        'email': 'Saroj.m@gmail.com',
        'phone': '9836764775',
        'date': '2024-01-30'
      },
      {
        'name': 'Saroj Kumar Sahu',
        'status': '',
        'email': 'Sarojkumarb@gmail.com',
        'phone': '9836764775',
        'date': '2024-02-01'
      },
      {
        'name': 'Vishnesh',
        'status': '',
        'email': 'Ravishankarp@gmail.com',
        'phone': '7364247899',
        'date': '2024-02-03'
      },
      {
        'name': 'Prakruti',
        'status': '',
        'email': 'Ravishankarp@gmail.com',
        'phone': '9986420334',
        'date': '2024-02-05'
      },
    ];

    final totalPages = (initialCustomers.length / 10).ceil();
    final paginatedItems = initialCustomers.take(10).toList();

    return ReferEmudhraSignStates(
      customers: initialCustomers,
      filteredCustomers: initialCustomers,
      paginatedCustomers: paginatedItems,
      totalPages: totalPages,
      totalItems: initialCustomers.length,
    );
  }

  bool get isMobileValid => mobileNumber == null || mobileNumber!.isEmpty
      ? false
      : MobileValidator.isValid(mobileNumber!);

  bool get isEmailValid => emailAddress == null || emailAddress!.isEmpty
      ? false
      : EmailValidator.isValid(emailAddress!);

  bool get isNameValid =>
      customerName != null &&
      customerName!.trim().isNotEmpty &&
      customerName!.trim().length >= 2;

  bool get isFormValid => isNameValid && isEmailValid && isMobileValid;

  ReferEmudhraSignStates copyWith({
    String? customerName,
    String? emailAddress,
    String? mobileNumber,
    bool? isLoading,
    bool? isSubmitting,
    bool? isResendingEmail,
    List<Map<String, dynamic>>? customers,
    List<Map<String, dynamic>>? filteredCustomers,
    List<Map<String, dynamic>>? paginatedCustomers,
    String? searchQuery,
    String? selectedFilter,
    int? currentPage,
    int? itemsPerPage,
    int? totalPages,
    int? totalItems,
    String? nameError,
    String? emailError,
    String? mobileError,
    bool? isFormSubmitted,
    bool? showSuccessBottomSheet,
    Map<String, dynamic>? activeFilters,
    int? activeFilterCount,
  }) {
    return ReferEmudhraSignStates(
      customerName: customerName ?? this.customerName,
      emailAddress: emailAddress ?? this.emailAddress,
      mobileNumber: mobileNumber ?? this.mobileNumber,
      isLoading: isLoading ?? this.isLoading,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isResendingEmail: isResendingEmail ?? this.isResendingEmail,
      customers: customers ?? this.customers,
      filteredCustomers: filteredCustomers ?? this.filteredCustomers,
      paginatedCustomers: paginatedCustomers ?? this.paginatedCustomers,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedFilter: selectedFilter ?? this.selectedFilter,
      currentPage: currentPage ?? this.currentPage,
      itemsPerPage: itemsPerPage ?? this.itemsPerPage,
      totalPages: totalPages ?? this.totalPages,
      totalItems: totalItems ?? this.totalItems,
      nameError: nameError ?? this.nameError,
      emailError: emailError ?? this.emailError,
      mobileError: mobileError ?? this.mobileError,
      isFormSubmitted: isFormSubmitted ?? this.isFormSubmitted,
      showSuccessBottomSheet:
          showSuccessBottomSheet ?? this.showSuccessBottomSheet,
      activeFilters: activeFilters ?? this.activeFilters,
      activeFilterCount: activeFilterCount ?? this.activeFilterCount,
    );
  }
}
