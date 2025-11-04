class PartnerDashboardState {
  final bool isLoading;
  final DateTime currentDate;

// Transactions
  final bool isTableLoading;
  final List<Map<String, dynamic>> allTransactions;
  final List<Map<String, dynamic>> paginatedTransactions;
  final int currentPage;
  final int totalPages;
  final int itemsPerPage;
  final int totalItems;
  final String? errorMessage;

// Application stats
  final int totalApplications;
  final int totalApplicationsYtd;
  final int totalApplicationsMtd;

// Sales stats
  final int totalSalesMtd;
  final int totalSalesYtd;
  final int totalSales;

// Commission stats
  final int totalCommission;
  final int yourCommission;
  final int referenceCommission;
  final int tierCommission;
  final int unclaimedCommission;

// Account manager
  final String accountName;


  PartnerDashboardState({
    this.isLoading = true,
    DateTime? currentDate,

    this.isTableLoading = true,
    this.allTransactions = const [],
    this.paginatedTransactions = const [],
    this.currentPage = 1,
    this.totalPages = 1,
    this.totalItems = 0,
    this.itemsPerPage = 10,
    this.errorMessage,

    this.totalApplications = 0,
    this.totalApplicationsYtd = 0,
    this.totalApplicationsMtd = 0,

    this.totalSalesMtd = 0,
    this.totalSalesYtd = 0, 
    this.totalSales = 0,

    this.totalCommission = 0,
    this.yourCommission = 0,
    this.referenceCommission = 0,
    this.tierCommission = 0,
    this.unclaimedCommission = 0,

    this.accountName = '',
  }) : currentDate = currentDate ?? DateTime.now();


  PartnerDashboardState copyWith({
    bool? isLoading,
    DateTime? currentDate,

    bool? isTableLoading,
    List<Map<String, dynamic>>? allTransactions,
    List<Map<String, dynamic>>? paginatedTransactions,
    int? currentPage,
    int? totalItems,
    int? totalPages,
    int? itemsPerPage,
    String? errorMessage,

    int? totalApplications,
    int? totalApplicationsYtd,
    int? totalApplicationsMtd,

    int? totalSalesMtd,
    int? totalSalesYtd, 
    int? totalSales,

    int? totalCommission,
    int? yourCommission,
    int? referenceCommission,
    int? tierCommission,
    int? unclaimedCommission,

    String? accountName,
  }) {
    return PartnerDashboardState(
      isLoading: isLoading ?? this.isLoading,
      currentDate: currentDate ?? this.currentDate,

      isTableLoading: isTableLoading ?? this.isTableLoading,
      allTransactions: allTransactions ?? this.allTransactions,
      paginatedTransactions:
          paginatedTransactions ?? this.paginatedTransactions,
      currentPage: currentPage ?? this.currentPage,
      totalPages: totalPages ?? this.totalPages,
      totalItems: totalItems ?? this.totalItems,
      itemsPerPage: itemsPerPage ?? this.itemsPerPage,
      errorMessage: errorMessage ?? this.errorMessage,

      totalApplications: totalApplications ?? this.totalApplications,
      totalApplicationsYtd: totalApplicationsYtd ?? this.totalApplicationsYtd,
      totalApplicationsMtd: totalApplicationsMtd ?? this.totalApplicationsMtd,

      totalSalesMtd: totalSalesMtd ?? this.totalSalesMtd,
      totalSalesYtd: totalSalesYtd ?? this.totalSalesYtd,
      totalSales: totalSales ?? this.totalSales,

      totalCommission: totalCommission ?? this.totalCommission,
      yourCommission: yourCommission ?? this.yourCommission,
      referenceCommission: referenceCommission ?? this.referenceCommission,
      tierCommission: tierCommission ?? this.tierCommission,
      unclaimedCommission: unclaimedCommission ?? this.unclaimedCommission,

      accountName: accountName ?? this.accountName,
    );
  }
}