import 'package:em_signer_flutter/commons/components/custome_pagination/custome_pagination.dart';
import 'package:em_signer_flutter/commons/components/custome_search_bar/custome_search_bar.dart';
import 'package:em_signer_flutter/commons/components/custome_table_controls/items_par_page_table_controls.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/active_applications_subscriptions_provider.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/widgets/active_applications_table.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/widgets/active_subscription_table.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/active_applications_subscriptions/widgets/show_items_per_page_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ActiveApplicationsSubscriptionsWidget extends ConsumerWidget {
  ActiveApplicationsSubscriptionsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(activeApplicationsSubscriptionsProvider);
    final viewModel =
        ref.read(activeApplicationsSubscriptionsProvider.notifier);

    return Expanded(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),

            // Applications Search Bar
            CustomeSearchBar(
              onSearchChanged: (text) => viewModel.searchApplications(text),
              hintText: 'Search by ID or certificate name',
            ),

            const SizedBox(height: 12),

            // Active applications controls
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: ItemsParPageTableControls(
                itemsPerPage: state.applicationsItemsPerPage,
                onItemsPerPageTap: () {
                  showItemsPerPageDialog(context, true, viewModel);
                },
                onExportTap: viewModel.hanldeApplicationsExport,
              ),
            ),

            const SizedBox(height: 12),

            // Active applications table
            SizedBox(
              height: 400,
              width: double.infinity,
              child: state.isAplicaitonsLoading &&
                      state.paginatedApplications.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : Stack(
                      children: [
                        ActiveApplicationsTable(
                          applications: state.paginatedApplications
                              .map((e) => e.toMap())
                              .toList(),
                        ),
                        Positioned(
                          top: 0,
                          bottom: 0,
                          right: 0,
                          width: 15,
                          child: IgnorePointer(
                            child: Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Colors.white70,
                                    Colors.white,
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),

            const SizedBox(height: 16),

            // Applications Pagination
            CustomePagination(
              currentPage: state.applicaitonsCurrentPage,
              totalPages: state.applicationsTotalPages,
              onPreviousPage: viewModel.previousPageForApplications,
              onNextPage: viewModel.nextPageForApplications,
              onPageTap: viewModel.goToPageForApplications,
            ),

            const SizedBox(height: 24),

            // Subscriptions Section Header
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                B1Medium(text: 'Active eSign subscriptions'),
              ],
            ),

            const SizedBox(height: 12),

            // Subscriptions Search Bar
            CustomeSearchBar(
              onSearchChanged: (text) =>
                  viewModel.searchActiveSubscriptions(text),
              hintText: 'Search by plan name or status',
            ),

            const SizedBox(height: 12),

            // Subscriptions controls
            Padding(
              padding: const EdgeInsets.only(left: 16),
              child: ItemsParPageTableControls(
                itemsPerPage: state.activeSubscriptionsItemsPerPage,
                onItemsPerPageTap: () {
                  showItemsPerPageDialog(context, false, viewModel);
                },
                onExportTap: viewModel.handleSubscriptionsExport,
              ),
            ),

            const SizedBox(height: 12),

            // Active subscriptions table
            SizedBox(
              height: 400,
              width: double.infinity,
              child: state.isActiveSubscriptionsLoading &&
                      state.paginatedActiveSubscriptions.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : Stack(
                      children: [
                        ActiveSubscriptionTable(
                          subscriptions: state.paginatedActiveSubscriptions
                              .map((e) => e.toMap())
                              .toList(),
                        ),
                        Positioned(
                          top: 0,
                          bottom: 0,
                          right: 0,
                          width: 15,
                          child: IgnorePointer(
                            child: Container(
                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    Colors.white70,
                                    Colors.white,
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),

            const SizedBox(height: 16),

            // Subscriptions Pagination
            CustomePagination(
              currentPage: state.activeSubscriptionsCurrentPage,
              totalPages: state.activeSubscriptionsTotalPages,
              onPreviousPage: viewModel.previousPageForSubscriptions,
              onNextPage: viewModel.nextPageForSubscriptions,
              onPageTap: viewModel.goToPageForSubscriptions,
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
