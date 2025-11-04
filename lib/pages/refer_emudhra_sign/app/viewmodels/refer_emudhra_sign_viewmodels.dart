import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/viewmodels/refer_emudhra_sign_states.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReferEmudhraSignViewmodels extends StateNotifier<ReferEmudhraSignStates> {
  ReferEmudhraSignViewmodels() : super(ReferEmudhraSignStates.initial());

  void updateCustomerName(String name) {
    state = state.copyWith(
      customerName: name,
    );
  }

  void updateEmail(String email) {
    state = state.copyWith(
      emailAddress: email,
    );
  }

  void updateMobile(String mobile) {
    state = state.copyWith(
      mobileNumber: mobile,
    );
  }

  void searchCustomers(String query) {
    state = state.copyWith(searchQuery: query);
    _filterCustomers();
  }

  void filterByStatus(String status) {
    state = state.copyWith(selectedFilter: status);
    _filterCustomers();
  }

  // Add filter methods
  void applyFilters(Map<String, dynamic> filters) {
    final filterCount = _calculateActiveFilterCount(filters);
    state = state.copyWith(
      activeFilters: filters,
      activeFilterCount: filterCount,
    );
    _filterCustomers();
  }

  void clearFilters() {
    state = state.copyWith(
      activeFilters: {},
      activeFilterCount: 0,
    );
    _filterCustomers();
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

    filters.forEach((key, value) {
      if (key != 'date' && value is List && (value as List).isNotEmpty) {
        count++;
      }
    });

    return count;
  }

  void _filterCustomers() {
    List<Map<String, dynamic>> filtered = List.from(state.customers);

    if (state.searchQuery.isNotEmpty) {
      filtered = filtered.where((customer) {
        final name = customer['name'].toString().toLowerCase();
        final email = customer['email'].toString().toLowerCase();
        final query = state.searchQuery.toLowerCase();
        return name.contains(query) || email.contains(query);
      }).toList();
    }

    if (state.selectedFilter != 'All') {
      filtered = filtered.where((customer) {
        return customer['status'] == state.selectedFilter;
      }).toList();
    }

    if (state.activeFilters['date'] != null) {
      filtered = _applyDateFilter(filtered, state.activeFilters['date']);
    }

    final totalItems = filtered.length;
    final totalPages = (totalItems / state.itemsPerPage).ceil();
    final currentPage = state.currentPage > totalPages ? 1 : state.currentPage;

    final startIndex = (currentPage - 1) * state.itemsPerPage;
    final endIndex = (startIndex + state.itemsPerPage).clamp(0, totalItems);
    final paginatedItems = filtered.sublist(startIndex, endIndex);

    state = state.copyWith(
      filteredCustomers: filtered,
      paginatedCustomers: paginatedItems,
      totalItems: totalItems,
      totalPages: totalPages,
      currentPage: currentPage,
    );
  }

  List<Map<String, dynamic>> _applyDateFilter(
    List<Map<String, dynamic>> customers,
    Map<String, dynamic> dateFilters,
  ) {
    final isDateRangeEnabled = dateFilters['isDateRangeEnabled'] ?? false;

    if (isDateRangeEnabled) {
      final fromDate = dateFilters['fromDate'] as String?;
      final toDate = dateFilters['toDate'] as String?;

      return customers.where((customer) {
        final customerDate = customer['date'] as String?;
        if (customerDate == null) return false;

        final customerDateTime = DateTime.tryParse(customerDate);
        if (customerDateTime == null) return false;

        bool passesFromDate = true;
        bool passesToDate = true;

        if (fromDate != null && fromDate.isNotEmpty) {
          final fromDateTime = DateTime.tryParse(fromDate);
          if (fromDateTime != null) {
            passesFromDate = customerDateTime.isAfter(fromDateTime) ||
                customerDateTime.isAtSameMomentAs(fromDateTime);
          }
        }

        if (toDate != null && toDate.isNotEmpty) {
          final toDateTime = DateTime.tryParse(toDate);
          if (toDateTime != null) {
            passesToDate = customerDateTime.isBefore(toDateTime) ||
                customerDateTime.isAtSameMomentAs(toDateTime);
          }
        }

        return passesFromDate && passesToDate;
      }).toList();
    } else {
      final singleDate = dateFilters['singleDate'] as String?;
      if (singleDate != null && singleDate.isNotEmpty) {
        final targetDate = DateTime.tryParse(singleDate);
        if (targetDate != null) {
          return customers.where((customer) {
            final customerDate = customer['date'] as String?;
            if (customerDate == null) return false;

            final customerDateTime = DateTime.tryParse(customerDate);
            if (customerDateTime == null) return false;

            return customerDateTime.year == targetDate.year &&
                customerDateTime.month == targetDate.month &&
                customerDateTime.day == targetDate.day;
          }).toList();
        }
      }
    }

    return customers;
  }

  void goToPage(int page) {
    if (page >= 1 && page <= state.totalPages && page != state.currentPage) {
      state = state.copyWith(currentPage: page);
      _updatePagination();
    }
  }

  void nextPage() {
    if (state.currentPage < state.totalPages) {
      state = state.copyWith(currentPage: state.currentPage + 1);
      _updatePagination();
    }
  }

  void previousPage() {
    if (state.currentPage > 1) {
      state = state.copyWith(currentPage: state.currentPage - 1);
      _updatePagination();
    }
  }

  void changeItemsPerPage(int itemsPerPage) {
    state = state.copyWith(
      itemsPerPage: itemsPerPage,
      currentPage: 1,
    );
    _filterCustomers();
  }

  void _updatePagination() {
    final startIndex = (state.currentPage - 1) * state.itemsPerPage;
    final endIndex = (startIndex + state.itemsPerPage)
        .clamp(0, state.filteredCustomers.length);
    final paginatedItems =
        state.filteredCustomers.sublist(startIndex, endIndex);

    state = state.copyWith(paginatedCustomers: paginatedItems);
  }

  Future<bool> submitForm() async {
    if (!state.isFormValid) return false;

    state = state.copyWith(isSubmitting: true);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 2));

      // Here you would make your actual API call
      // Example: await _referCustomerRepository.referCustomer({
      //   'name': state.customerName,
      //   'email': state.emailAddress,
      //   'mobile': state.mobileNumber,
      // });

      state = state.copyWith(
        isSubmitting: false,
        isFormSubmitted: true,
        showSuccessBottomSheet: true,
      );

      return true;
    } catch (e) {
      state = state.copyWith(isSubmitting: false);
      return false;
    }
  }

  Future<bool> resendEmail(String email) async {
    state = state.copyWith(isResendingEmail: true);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Here you would make your actual API call
      // await _customerRepository.resendEmail(email);

      state = state.copyWith(isResendingEmail: false);
      return true;
    } catch (e) {
      state = state.copyWith(isResendingEmail: false);
      return false;
    }
  }

  void resetForm() {
    state = state.copyWith(
      customerName: '',
      emailAddress: '',
      mobileNumber: '',
      nameError: null,
      emailError: null,
      mobileError: null,
      isFormSubmitted: false,
      showSuccessBottomSheet: false,
    );
  }

  void hideSuccessBottomSheet() {
    state = state.copyWith(showSuccessBottomSheet: false);
  }

  // Load customer list (if needed from API)
  Future<void> loadCustomers() async {
    state = state.copyWith(isLoading: true);

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Here you would fetch customers from API
      // final customers = await _customerRepository.getCustomers();

      state = state.copyWith(
        isLoading: false,
        // customers: customers,
        // filteredCustomers: customers,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  void addNewCustomer(Map<String, dynamic> customer) {
    final updatedCustomers = [...state.customers, customer];
    state = state.copyWith(customers: updatedCustomers);
    _filterCustomers();
  }

  // Update customer status
  void updateCustomerStatus(String email, String newStatus) {
    final updatedCustomers = state.customers.map((customer) {
      if (customer['email'] == email) {
        return {...customer, 'status': newStatus};
      }
      return customer;
    }).toList();

    state = state.copyWith(customers: updatedCustomers);
    _filterCustomers();
  }
}
