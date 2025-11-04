class DscMenuAndApplicationsState {
  final bool isLoading;
  final List<Map<String, dynamic>> allApplications;
  final List<Map<String, dynamic>> filteredApplications;
  final List<Map<String, dynamic>> paginatedApplications;
  final String searchQuery;
  final int currentPage;
  final int itemsPerPage;
  final int totalPages;
  final String? errorMessage;
  final List<String> selectedFilters;
  final Map<String, dynamic> activeFilters;

  const DscMenuAndApplicationsState({
    this.isLoading = false,
    this.allApplications = const [],
    this.filteredApplications = const [],
    this.paginatedApplications = const [],
    this.searchQuery = '',
    this.currentPage = 1,
    this.itemsPerPage = 10,
    this.totalPages = 0,
    this.errorMessage,
    this.selectedFilters = const [],
    this.activeFilters = const {},
  });

  int get activeFilterCount {
    int count = 0;

    if (activeFilters['date'] != null) {
      final dateFilters = activeFilters['date'] as Map<String, dynamic>;
      if (dateFilters['singleDate']?.isNotEmpty == true ||
          dateFilters['fromDate']?.isNotEmpty == true ||
          dateFilters['toDate']?.isNotEmpty == true) {
        count++;
      }
    }

    if (activeFilters['category'] != null) {
      final categoryFilters = activeFilters['category'] as List<String>;
      if (categoryFilters.isNotEmpty) {
        count++;
      }
    }

    if (activeFilters['product_type'] != null) {
      final productTypeFilters = activeFilters['product_type'] as List<String>;
      if (productTypeFilters.isNotEmpty) {
        count++;
      }
    }

    return count;
  }

  DscMenuAndApplicationsState copyWith({
    bool? isLoading,
    List<Map<String, dynamic>>? allApplications,
    List<Map<String, dynamic>>? filteredApplications,
    List<Map<String, dynamic>>? paginatedApplications,
    String? searchQuery,
    int? currentPage,
    int? itemsPerPage,
    int? totalPages,
    String? errorMessage,
    List<String>? selectedFilters,
    Map<String, dynamic>? activeFilters,
  }) {
    return DscMenuAndApplicationsState(
      isLoading: isLoading ?? this.isLoading,
      allApplications: allApplications ?? this.allApplications,
      filteredApplications: filteredApplications ?? this.filteredApplications,
      paginatedApplications:
          paginatedApplications ?? this.paginatedApplications,
      searchQuery: searchQuery ?? this.searchQuery,
      currentPage: currentPage ?? this.currentPage,
      itemsPerPage: itemsPerPage ?? this.itemsPerPage,
      totalPages: totalPages ?? this.totalPages,
      errorMessage: errorMessage,
      selectedFilters: selectedFilters ?? this.selectedFilters,
      activeFilters: activeFilters ?? this.activeFilters,
    );
  }
}
