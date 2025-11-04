import 'package:em_signer_flutter/pages/applicant_application_page/domain/entities/active_esign_subscription_entity.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/entities/active_application_entity.dart';

class ActiveApplicationsSubscriptionsState {
  final bool isLoading;
  final String error;

  final List<ActiveApplicationEntity> applications;
  final List<ActiveApplicationEntity> paginatedApplications;
  final List<ActiveApplicationEntity> filteredApplications;

  final bool isAplicaitonsLoading;
  final int applicaitonsCurrentPage;
  final int applicationsTotalPages;
  final int applicationsItemsPerPage;
  final int applicationsTotalItems;
  final String applicaitonsError;
  final String currentApplicationsSearchQuery;

  final List<ActiveEsignSubscriptionEntity> activeSubscriptions;
  final List<ActiveEsignSubscriptionEntity> paginatedActiveSubscriptions;
  final List<ActiveEsignSubscriptionEntity> filteredActiveSubscriptions;

  final bool isActiveSubscriptionsLoading;
  final int activeSubscriptionsCurrentPage;
  final int activeSubscriptionsTotalPages;
  final int activeSubscriptionsItemsPerPage;
  final int activeSubscriptionsTotalItems;
  final String activeSubscriptionsError;
  final String currentActiveSubscriptionsSearchQuery;

  const ActiveApplicationsSubscriptionsState({
    this.isLoading = false,
    this.error = '',
    this.applications = const [],
    this.paginatedApplications = const [],
    this.filteredApplications = const [],
    this.isAplicaitonsLoading = false,
    this.applicaitonsCurrentPage = 1,
    this.applicationsTotalPages = 1,
    this.applicationsItemsPerPage = 10,
    this.applicationsTotalItems = 0,
    this.applicaitonsError = '',
    this.currentApplicationsSearchQuery = '',
    this.activeSubscriptions = const [],
    this.paginatedActiveSubscriptions = const [],
    this.filteredActiveSubscriptions = const [],
    this.isActiveSubscriptionsLoading = false,
    this.activeSubscriptionsCurrentPage = 1,
    this.activeSubscriptionsTotalPages = 1,
    this.activeSubscriptionsItemsPerPage = 10,
    this.activeSubscriptionsTotalItems = 0,
    this.activeSubscriptionsError = '',
    this.currentActiveSubscriptionsSearchQuery = '',
  });

  ActiveApplicationsSubscriptionsState copyWith({
    bool? isLoading,
    String? error,
    List<ActiveApplicationEntity>? applications,
    List<ActiveApplicationEntity>? paginatedApplications,
    List<ActiveApplicationEntity>? filteredApplications,
    bool? isAplicaitonsLoading,
    int? applicaitonsCurrentPage,
    int? applicationsTotalPages,
    int? applicationsItemsPerPage,
    int? applicationsTotalItems,
    String? applicaitonsError,
    String? currentApplicationsSearchQuery,
    List<ActiveEsignSubscriptionEntity>? activeSubscriptions,
    List<ActiveEsignSubscriptionEntity>? paginatedActiveSubscriptions,
    List<ActiveEsignSubscriptionEntity>? filteredActiveSubscriptions,
    bool? isActiveSubscriptionsLoading,
    int? activeSubscriptionsCurrentPage,
    int? activeSubscriptionsTotalPages,
    int? activeSubscriptionsItemsPerPage,
    int? activeSubscriptionsTotalItems,
    String? activeSubscriptionsError,
    String? currentActiveSubscriptionsSearchQuery,
  }) {
    return ActiveApplicationsSubscriptionsState(
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
      applications: applications ?? this.applications,
      paginatedApplications:
          paginatedApplications ?? this.paginatedApplications,
      filteredApplications: filteredApplications ?? this.filteredApplications,
      isAplicaitonsLoading: isAplicaitonsLoading ?? this.isAplicaitonsLoading,
      applicaitonsCurrentPage:
          applicaitonsCurrentPage ?? this.applicaitonsCurrentPage,
      applicationsTotalPages:
          applicationsTotalPages ?? this.applicationsTotalPages,
      applicationsItemsPerPage:
          applicationsItemsPerPage ?? this.applicationsItemsPerPage,
      applicationsTotalItems:
          applicationsTotalItems ?? this.applicationsTotalItems,
      applicaitonsError: applicaitonsError ?? this.applicaitonsError,
      currentApplicationsSearchQuery:
          currentApplicationsSearchQuery ?? this.currentApplicationsSearchQuery,
      activeSubscriptions: activeSubscriptions ?? this.activeSubscriptions,
      paginatedActiveSubscriptions:
          paginatedActiveSubscriptions ?? this.paginatedActiveSubscriptions,
      filteredActiveSubscriptions:
          filteredActiveSubscriptions ?? this.filteredActiveSubscriptions,
      isActiveSubscriptionsLoading:
          isActiveSubscriptionsLoading ?? this.isActiveSubscriptionsLoading,
      activeSubscriptionsCurrentPage:
          activeSubscriptionsCurrentPage ?? this.activeSubscriptionsCurrentPage,
      activeSubscriptionsTotalPages:
          activeSubscriptionsTotalPages ?? this.activeSubscriptionsTotalPages,
      activeSubscriptionsItemsPerPage: activeSubscriptionsItemsPerPage ??
          this.activeSubscriptionsItemsPerPage,
      activeSubscriptionsTotalItems:
          activeSubscriptionsTotalItems ?? this.activeSubscriptionsTotalItems,
      activeSubscriptionsError:
          activeSubscriptionsError ?? this.activeSubscriptionsError,
      currentActiveSubscriptionsSearchQuery:
          currentActiveSubscriptionsSearchQuery ??
              this.currentActiveSubscriptionsSearchQuery,
    );
  }
}
