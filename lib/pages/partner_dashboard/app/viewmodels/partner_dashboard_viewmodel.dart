import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/viewmodels/partner_dashboard_state.dart';

class PartnerDashboardViewmodel extends StateNotifier<PartnerDashboardState> {
  PartnerDashboardViewmodel() : super(PartnerDashboardState()) {
    fetchDataForDate(state.currentDate);
  }

  static const List<int> itemsPerPageOptions = [5, 10, 20, 50];

  void setCurrentDate(DateTime date) {
    state = state.copyWith(currentDate: date, isLoading: true);
    fetchDataForDate(date);
  }

  Future<void> fetchDataForDate(DateTime date) async {
    state = state.copyWith(
        isLoading: true, isTableLoading: true, errorMessage: null);

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final transactions = _generateMockTransactionsForDate(date);

      final totalSales = _calculateTotalSales(transactions);
      final commissions = _calculateCommissions(transactions);

      state = state.copyWith(
        allTransactions: transactions,
        totalItems: transactions.length,
        paginatedTransactions: transactions,
        accountName: 'John Doe',
        isLoading: false,

        // Dynamic stats
        totalApplications: transactions.length,
        totalApplicationsYtd: (transactions.length * 0.6).round(),
        totalApplicationsMtd: (transactions.length * 0.4).round(),

        totalSales: totalSales,
        totalSalesYtd: (totalSales * 0.6).round(),
        totalSalesMtd: (totalSales * 0.4).round(),

        totalCommission: commissions['total']!,
        yourCommission: commissions['your']!,
        referenceCommission: commissions['reference']!,
        tierCommission: commissions['tier']!,
        unclaimedCommission: commissions['unclaimed']!,
      );

      _updatePagination();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'Failed to fetch data: ${e.toString()}',
      );
    }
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

  void nextPage() => goToPage(state.currentPage + 1);
  void previousPage() => goToPage(state.currentPage - 1);

  void _updatePagination() {
    final totalItems = state.allTransactions.length;
    final totalPages =
        totalItems == 0 ? 1 : (totalItems / state.itemsPerPage).ceil();
    final currentPage = state.currentPage.clamp(1, totalPages);
    final start = (currentPage - 1) * state.itemsPerPage;
    final end = (start + state.itemsPerPage).clamp(0, totalItems);

    final pageItems = state.allTransactions.sublist(start, end);

    state = state.copyWith(
      paginatedTransactions: pageItems,
      totalPages: totalPages,
      currentPage: currentPage,
      isTableLoading: false,
    );
  }

  List<Map<String, dynamic>> _generateMockTransactionsForDate(DateTime date) {
    final now = DateTime.now();
    final daysAgo = now.difference(date).inDays;

    if (daysAgo == 0) {
      return List.generate(
          50,
          (i) => {
                'name': 'Today User $i',
                'status': 'View Status',
                'productType': 'Class 3 – General 2 Year',
                'price': '1500',
                'supportPrice': '-',
                'paymentStatus': 'Completed',
                'kycStatus': 'Approved',
                'createdDate': _formatDate(date),
              });
    } else if (daysAgo == 1) {
      return List.generate(
          20,
          (i) => {
                'name': 'Yesterday User $i',
                'status': 'View Status',
                'productType': 'Foreign Class 3– 2 Years',
                'price': '10000',
                'supportPrice': '500',
                'paymentStatus': 'Pending',
                'kycStatus': 'Awaiting approval',
                'createdDate': _formatDate(date),
              });
    } else {
      return List.generate(
          4,
          (i) => {
                'name': 'User ${i + 1} (2 days ago)',
                'status': 'View Status',
                'productType': i % 2 == 0
                    ? 'Class 3 – General 2 Year'
                    : 'Foreign Class 3– 2 Years',
                'price': i % 2 == 0 ? '1500' : '10000',
                'supportPrice': '-',
                'paymentStatus': 'Failed',
                'kycStatus': 'Rejected',
                'createdDate': _formatDate(date),
              });
    }
  }

  int _calculateTotalSales(List<Map<String, dynamic>> transactions) {
    return transactions.fold(0, (sum, txn) {
      final price = int.tryParse(txn['price'].toString()) ?? 0;
      return sum + price;
    });
  }

  Map<String, int> _calculateCommissions(
      List<Map<String, dynamic>> transactions) {
    final totalSales = _calculateTotalSales(transactions);
    return {
      'total': (totalSales * 0.15).round(),
      'your': (totalSales * 0.05).round(),
      'reference': (totalSales * 0.03).round(),
      'tier': (totalSales * 0.02).round(),
      'unclaimed': (totalSales * 0.05).round(),
    };
  }

  String _formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}-${date.month.toString().padLeft(2, '0')}-${date.year}';
  }

  void onCallTap() {}
  void onEmailTap() {}
  void onWhatsappTap() {}
  void onReferDscApplication() {}
  void handleClaimCommission() {}
}
