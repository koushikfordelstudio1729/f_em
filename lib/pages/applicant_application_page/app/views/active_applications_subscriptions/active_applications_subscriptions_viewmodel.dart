import 'dart:async';

import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/active_applications_subscriptions_state.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/entities/active_application_entity.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/entities/active_esign_subscription_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ActiveApplicationsSubscriptionsViewmodel
    extends StateNotifier<ActiveApplicationsSubscriptionsState> {
  Timer? _applicationsSearchDebounce;
  Timer? _subscriptionsSearchDebounce;

  ActiveApplicationsSubscriptionsViewmodel()
      : super(const ActiveApplicationsSubscriptionsState()) {
    initialize();
  }

  @override
  void dispose() {
    _applicationsSearchDebounce?.cancel();
    _subscriptionsSearchDebounce?.cancel();
    super.dispose();
  }

  Future<void> initialize() async {
    // Initial fetch of applications and subscriptions
    fetchActiveApplications();
    fetchActiveSubscriptions();
  }

  Future<void> fetchActiveApplications() async {
    state = state.copyWith(isAplicaitonsLoading: true);
    try {
      // Simulate fetching data
      await Future.delayed(const Duration(seconds: 1));

      // Example data
      final applications = List.generate(
          50,
          (index) => ActiveApplicationEntity(
                applicationId: '${index + 999009}',
                kycStatus: index % 3 == 0 ? '-' : 'Pending',
                certifficateName:
                    index % 3 == 0 ? 'Class 3 - Platinum organization' : 'DGFT',
                validFrom: DateTime(2023, 1, 1),
                validTill: DateTime(2024, 1, 1),
                action: index % 3 == 0 ? 'view' : '',
                dscDate: DateTime(2023, 1, 1),
              ));
      state = state.copyWith(
        applications: applications,
        paginatedApplications: applications,
        isAplicaitonsLoading: false,
        applicationsTotalItems: applications.length,
        applicaitonsError: '',
      );
      _updateApplicationsPagination();
    } catch (e) {
      state = state.copyWith(
        isAplicaitonsLoading: false,
        applicaitonsError: 'Failed to fetch applications',
      );
    }
  }

  Future<void> fetchActiveSubscriptions() async {
    state = state.copyWith(isActiveSubscriptionsLoading: true);
    try {
      // Simulate fetching data
      await Future.delayed(const Duration(milliseconds: 500));

      // Example data
      final subscriptions = List.generate(
          50,
          (index) => ActiveEsignSubscriptionEntity(
                subscriptionId: '${index + 1000}',
                planName: index % 3 == 0
                    ? 'Professional- 500 eSigns'
                    : 'Personal- 150 eSigns',
                status: index % 3 == 0 ? '-' : 'Pending',
                startDate: DateTime(2023, 1, 1),
                endDate: DateTime(2024, 1, 1),
              ));
      state = state.copyWith(
        activeSubscriptions: subscriptions,
        isActiveSubscriptionsLoading: false,
        activeSubscriptionsTotalItems: subscriptions.length,
        paginatedActiveSubscriptions: subscriptions,
        activeSubscriptionsError: '',
      );
      _updateSubscriptionsPagination();
    } catch (e) {
      state = state.copyWith(
        isActiveSubscriptionsLoading: false,
        activeSubscriptionsError: 'Failed to fetch subscriptions',
      );
    }
  }

  void setApplicationsItemsPerPage(int items) {
    state = state.copyWith(
      applicationsItemsPerPage: items,
      applicaitonsCurrentPage: 1,
    );
    _updateApplicationsPagination();
  }

  void setActiveSubscriptionsItemsPerPage(int items) {
    state = state.copyWith(
      activeSubscriptionsItemsPerPage: items,
      activeSubscriptionsCurrentPage: 1,
    );
    _updateSubscriptionsPagination();
  }

  void goToPageForApplications(int p1) {
    if (p1 >= 1 && p1 <= state.applicationsTotalPages) {
      state = state.copyWith(applicaitonsCurrentPage: p1);
      _updateApplicationsPagination();
    }
  }

  void nextPageForApplications() {
    goToPageForApplications(state.applicaitonsCurrentPage + 1);
  }

  void previousPageForApplications() {
    goToPageForApplications(state.applicaitonsCurrentPage - 1);
  }

  void goToPageForSubscriptions(int p1) {
    if (p1 >= 1 && p1 <= state.activeSubscriptionsTotalPages) {
      state = state.copyWith(activeSubscriptionsCurrentPage: p1);
      _updateSubscriptionsPagination();
    }
  }

  void nextPageForSubscriptions() {
    goToPageForSubscriptions(state.activeSubscriptionsCurrentPage + 1);
  }

  void previousPageForSubscriptions() {
    goToPageForSubscriptions(state.activeSubscriptionsCurrentPage - 1);
  }

  void _updateApplicationsPagination({bool useFiltered = false}) {
    final dataSource =
        useFiltered || state.currentApplicationsSearchQuery.isNotEmpty
            ? state.filteredApplications
            : state.applications;

    final totalItems = dataSource.length;
    final totalPages = totalItems == 0
        ? 1
        : (totalItems / state.applicationsItemsPerPage).ceil();
    final currentPage = state.applicaitonsCurrentPage.clamp(1, totalPages);
    final start = (currentPage - 1) * state.applicationsItemsPerPage;
    final end = (start + state.applicationsItemsPerPage).clamp(0, totalItems);

    final pageItems = dataSource.sublist(start, end);

    state = state.copyWith(
      paginatedApplications: pageItems,
      applicationsTotalPages: totalPages,
      applicaitonsCurrentPage: currentPage,
    );
  }

  void _updateSubscriptionsPagination({bool useFiltered = false}) {
    final dataSource =
        useFiltered || state.currentActiveSubscriptionsSearchQuery.isNotEmpty
            ? state.filteredActiveSubscriptions
            : state.activeSubscriptions;

    final totalItems = dataSource.length;
    final totalPages = totalItems == 0
        ? 1
        : (totalItems / state.activeSubscriptionsItemsPerPage).ceil();
    final currentPage =
        state.activeSubscriptionsCurrentPage.clamp(1, totalPages);
    final start = (currentPage - 1) * state.activeSubscriptionsItemsPerPage;
    final end =
        (start + state.activeSubscriptionsItemsPerPage).clamp(0, totalItems);

    final pageItems = dataSource.sublist(start, end);

    state = state.copyWith(
      paginatedActiveSubscriptions: pageItems,
      activeSubscriptionsTotalPages: totalPages,
      activeSubscriptionsCurrentPage: currentPage,
    );
  }

void searchApplications(String query) {
  _applicationsSearchDebounce?.cancel();
  _applicationsSearchDebounce = Timer(const Duration(milliseconds: 300), () {
    final trimmedQuery = query.trim().toLowerCase();

    final isQueryEmpty = trimmedQuery.isEmpty;

    final source = state.applications;

    final filtered = isQueryEmpty
      ? source
      : source.where((app) {
        final idMatch =
                app.applicationId.toLowerCase().contains(trimmedQuery);
            final nameMatch =
                app.certifficateName.toLowerCase().contains(trimmedQuery);
            return idMatch || nameMatch;
          }).toList();

    state = state.copyWith(
      currentApplicationsSearchQuery: query,
      filteredApplications: filtered,
      applicaitonsCurrentPage: 1,
      applicationsTotalItems: filtered.length,
    );

    _updateApplicationsPagination(useFiltered: !isQueryEmpty);
  });
}


void searchActiveSubscriptions(String query) {
  _subscriptionsSearchDebounce?.cancel();
  _subscriptionsSearchDebounce = Timer(const Duration(milliseconds: 300), () {
    final trimmedQuery = query.trim().toLowerCase();

    final isQueryEmpty = trimmedQuery.isEmpty;

    final source = state.activeSubscriptions;

    final filtered = isQueryEmpty
        ? source
        : source.where((sub) {
            final idMatch =
                sub.subscriptionId.toLowerCase().contains(trimmedQuery);
            final planMatch =
                sub.planName.toLowerCase().contains(trimmedQuery);
            return idMatch || planMatch;
          }).toList();

    state = state.copyWith(
      currentActiveSubscriptionsSearchQuery: query,
      filteredActiveSubscriptions: filtered,
      activeSubscriptionsCurrentPage: 1,
      activeSubscriptionsTotalItems: filtered.length,
    );

    _updateSubscriptionsPagination(useFiltered: !isQueryEmpty);
  });
}

  void hanldeApplicationsExport() {
    // TODO: Implement logic to export applications
  }
  void handleSubscriptionsExport() {
    // TODO: Implement logic to export subscriptions
  }
}
