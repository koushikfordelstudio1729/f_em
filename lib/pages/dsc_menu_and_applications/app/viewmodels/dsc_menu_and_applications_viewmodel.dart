import 'package:em_signer_flutter/pages/dsc_menu_and_applications/app/viewmodels/dsc_menu_and_applications_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DscMenuAndApplicationsViewmodel
    extends StateNotifier<DscMenuAndApplicationsState> {
  DscMenuAndApplicationsViewmodel()
      : super(const DscMenuAndApplicationsState()) {
    _initializeData();
  }

  void _initializeData() {
    final mockApplications = _generateMockApplications();
    state = state.copyWith(
      allApplications: mockApplications,
      filteredApplications: mockApplications,
    );
    _updatePagination();
  }

  List<Map<String, dynamic>> _generateMockApplications() {
    return [
      {
        'name': 'Saroj',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '',
        'commission': '',
        'createdDate': '11-04-2025',
        'orderNo': '8772647256',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Saroj Bhavasar',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '',
        'commission': '',
        'createdDate': '11-04-2025',
        'orderNo': '7652837459',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Vishwesh',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '1000',
        'commission': '',
        'createdDate': '11-04-2025',
        'orderNo': '8772647256',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Prakruthi',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '4561986453',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Prakruthi',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '7652837459',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Jayesh Sai',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '4561966453',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Saroj',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '',
        'commission': '4000',
        'createdDate': '10-04-2025',
        'orderNo': '8772647256',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Saroj Kumar Sahu',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '1000',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '4561986453',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Vishwesh',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '600',
        'createdDate': '10-04-2025',
        'orderNo': '8772647256',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Prakruthi',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '7652837459',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Saroj',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '',
        'commission': '',
        'createdDate': '11-04-2025',
        'orderNo': '8772647256',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Saroj Bhavasar',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '',
        'commission': '',
        'createdDate': '11-04-2025',
        'orderNo': '7652837459',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Vishwesh',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '1000',
        'commission': '',
        'createdDate': '11-04-2025',
        'orderNo': '8772647256',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Prakruthi',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '4561986453',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Prakruthi',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '7652837459',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Jayesh Sai',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '4561966453',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Saroj',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '',
        'commission': '4000',
        'createdDate': '10-04-2025',
        'orderNo': '8772647256',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Saroj Kumar Sahu',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '1000',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '4561986453',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Vishwesh',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '600',
        'createdDate': '10-04-2025',
        'orderNo': '8772647256',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Prakruthi',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '7652837459',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Saroj',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '',
        'commission': '',
        'createdDate': '11-04-2025',
        'orderNo': '8772647256',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Saroj Bhavasar',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '',
        'commission': '',
        'createdDate': '11-04-2025',
        'orderNo': '7652837459',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Vishwesh',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '1000',
        'commission': '',
        'createdDate': '11-04-2025',
        'orderNo': '8772647256',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Prakruthi',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '4561986453',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Prakruthi',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '7652837459',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Jayesh Sai',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '4561966453',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Saroj',
        'productType': 'Foreign Class 3 - 2 Years',
        'category': 'Organisation',
        'price': '10000',
        'supportPrice': '',
        'commission': '4000',
        'createdDate': '10-04-2025',
        'orderNo': '8772647256',
        'applicationId': '75233486',
        'status': 'View Status',
      },
      {
        'name': 'Saroj Kumar Sahu',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '1000',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '4561986453',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Vishwesh',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '600',
        'createdDate': '10-04-2025',
        'orderNo': '8772647256',
        'applicationId': '562343135',
        'status': 'View Status',
      },
      {
        'name': 'Prakruthi',
        'productType': 'Class 3 - General 2 Year',
        'category': 'Individual',
        'price': '1500',
        'supportPrice': '',
        'commission': '',
        'createdDate': '10-04-2025',
        'orderNo': '7652837459',
        'applicationId': '75233486',
        'status': 'View Status',
      },
    ];
  }

  Future<void> loadApplications() async {
    state = state.copyWith(isLoading: true, errorMessage: null);

    try {
      await Future.delayed(const Duration(seconds: 1));
      final applications = _generateMockApplications();
      state = state.copyWith(
        allApplications: applications,
        filteredApplications: applications,
        isLoading: false,
      );
      _updatePagination();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to load applications: ${e.toString()}',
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

  // New method to handle filter application from the filter component
  void applyFilters(Map<String, dynamic> filters) {
    state = state.copyWith(activeFilters: filters, currentPage: 1);
    _applyFiltersToData();
  }

  void clearFilters() {
    state = state.copyWith(
      selectedFilters: [],
      activeFilters: {},
      currentPage: 1,
    );
    _applyFiltersToData();
  }

  void toggleFilter(String filter) {
    final filters = List<String>.from(state.selectedFilters);
    if (filters.contains(filter)) {
      filters.remove(filter);
    } else {
      filters.add(filter);
    }
    state = state.copyWith(selectedFilters: filters, currentPage: 1);
    _applyFiltersToData();
  }

  void _applyFilters() {
    _applyFiltersToData();
  }

  void _applyFiltersToData() {
    List<Map<String, dynamic>> filtered = List.from(state.allApplications);

    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      filtered = filtered.where((application) {
        return application['name'].toString().toLowerCase().contains(query) ||
            application['orderNo'].toString().toLowerCase().contains(query) ||
            application['productType']
                .toString()
                .toLowerCase()
                .contains(query) ||
            application['applicationId']
                .toString()
                .toLowerCase()
                .contains(query);
      }).toList();
    }

    if (state.activeFilters.isNotEmpty) {
      if (state.activeFilters['date'] != null) {
        final dateFilters = state.activeFilters['date'] as Map<String, dynamic>;
      }

      if (state.activeFilters['category'] != null) {
        final categoryFilters = state.activeFilters['category'] as List<String>;
        if (categoryFilters.isNotEmpty) {
          filtered = filtered.where((application) {
            final appCategory =
                application['category'].toString().toLowerCase();
            return categoryFilters.any((filter) {
              switch (filter) {
                case 'organisation':
                  return appCategory == 'organisation';
                case 'individual':
                  return appCategory == 'individual';
                default:
                  return false;
              }
            });
          }).toList();
        }
      }

      if (state.activeFilters['product_type'] != null) {
        final productTypeFilters =
            state.activeFilters['product_type'] as List<String>;
        if (productTypeFilters.isNotEmpty) {
          filtered = filtered.where((application) {
            final appProductType = application['productType'].toString();
            return productTypeFilters.any((filter) {
              switch (filter) {
                case 'class3_general_1':
                  return appProductType == 'Class 3 – General 1 Year';
                case 'class3_general_2':
                  return appProductType == 'Class 3 - General 2 Year';
                case 'class3_dgft_1':
                  return appProductType == 'Class 3 - DGFT 1 Year';
                case 'class3_dgft_2':
                  return appProductType == 'Class 3 - DGFT 2 Year';
                case 'dgft_2':
                  return appProductType == 'DGFT 2 Year';
                case 'dgft_3':
                  return appProductType == 'DGFT 3 Year';
                default:
                  return false;
              }
            });
          }).toList();
        }
      }
    }

    if (state.selectedFilters.isNotEmpty) {
      filtered = filtered.where((application) {
        return state.selectedFilters.any((filter) {
          switch (filter) {
            case 'Organisation':
              return application['category'] == 'Organisation';
            case 'Individual':
              return application['category'] == 'Individual';
            case 'Class 3 - General 2 Year':
              return application['productType'] == 'Class 3 - General 2 Year';
            case 'Foreign Class 3 - 2 Years':
              return application['productType'] == 'Foreign Class 3 - 2 Years';
            default:
              return true;
          }
        });
      }).toList();
    }

    state = state.copyWith(filteredApplications: filtered);
    _updatePagination();
  }

  void _updatePagination() {
    final totalItems = state.filteredApplications.length;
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
    final paginatedApplications = state.filteredApplications.sublist(
      startIndex,
      endIndex > totalItems ? totalItems : endIndex,
    );

    state = state.copyWith(
      paginatedApplications: paginatedApplications,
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
}

final itemsPerPageOptions = [5, 10, 20, 50];

final filterOptions = [
  'Organisation',
  'Individual',
  'Class 3 - General 2 Year',
  'Foreign Class 3 - 2 Years'
];
