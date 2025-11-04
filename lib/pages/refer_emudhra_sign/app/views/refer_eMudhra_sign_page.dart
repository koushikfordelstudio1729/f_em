import 'package:em_signer_flutter/commons/components/custom_drawer/custom_drawer.dart';
import 'package:em_signer_flutter/commons/components/custome_filters/custome_filters.dart';
import 'package:em_signer_flutter/commons/components/custome_filters/filter_config_class.dart';
import 'package:em_signer_flutter/commons/components/custome_pagination/custome_pagination.dart';
import 'package:em_signer_flutter/commons/components/custome_search_bar/custome_search_bar.dart';
import 'package:em_signer_flutter/commons/components/custome_table_controls/custome_table_controls.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/providers/refer_eMudhra_sign_di.dart';
import 'package:em_signer_flutter/pages/refer_emudhra_sign/app/views/widgets/items_per_page_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'widgets/customer_data_table.dart';
import 'widgets/customer_list_header.dart';

class ReferEmudhraSignPage extends ConsumerWidget {
  const ReferEmudhraSignPage({super.key});

  FilterConfig _createReferEmudhraFilterConfig(WidgetRef ref) {
    final viewModel = ref.read(referEmudhraSignProvider.notifier);
    ref.watch(referEmudhraSignProvider);

    return FilterConfig(
      sections: [
        FilterSection(
          id: 'date',
          title: 'Date',
          type: FilterType.date,
        ),
      ],
      onApply: (filters) {
        viewModel.applyFilters(filters);
      },
      onClear: () {
        viewModel.clearFilters();
      },
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(referEmudhraSignProvider);
    final viewModel = ref.read(referEmudhraSignProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      drawer: const CustomDrawer(selectedSection: DrawerSection.referEMudhra,),
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Positioned.fill(
              child: Column(
                children: [
                  const HomeHeaderWidget(),
                  Expanded(
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomerListHeader(
                              onReferCustomerPressed: () {
                                context.push('/refer-emudhra-sign-form');
                              },
                            ),
                            const SizedBox(height: 20),
                            CustomeSearchBar(
                              onSearchChanged: viewModel.searchCustomers,
                            ),
                            const SizedBox(height: 16),
                            CustomeFilters(
                              filterConfig:
                                  _createReferEmudhraFilterConfig(ref),
                              activeFilterCount: state.activeFilterCount,
                              appliedFilters: state.activeFilters,
                            ),
                            const SizedBox(height: 12),
                            CustomeTableControls(
                              itemsPerPage: state.itemsPerPage,
                              onItemsPerPageTap: () {
                                showItemsPerPageDialog(context, viewModel);
                              },
                              onDownloadTap: () {},
                            ),
                            const SizedBox(height: 16),
                            Expanded(
                              child: CustomerDataTable(
                                customers: state.paginatedCustomers,
                                isResendingEmail: state.isResendingEmail,
                                onResendEmail: viewModel.resendEmail,
                              ),
                            ),
                            CustomePagination(
                              currentPage: state.currentPage,
                              totalPages: state.totalPages,
                              onPreviousPage: viewModel.previousPage,
                              onNextPage: viewModel.nextPage,
                              onPageTap: viewModel.goToPage,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
