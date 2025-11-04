import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/custom_drawer/custom_drawer.dart';
import 'package:em_signer_flutter/commons/components/custom_navbar/custom_navbar.dart';
import 'package:em_signer_flutter/commons/components/custome_filters/custome_filters.dart';
import 'package:em_signer_flutter/commons/components/custome_filters/filter_config_class.dart';
import 'package:em_signer_flutter/commons/components/custome_pagination/custome_pagination.dart';
import 'package:em_signer_flutter/commons/components/custome_search_bar/custome_search_bar.dart';
import 'package:em_signer_flutter/commons/components/custome_table_controls/custome_table_controls.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/providers/claim_commission_provider.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/views/claim_commission_notice_page.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/views/widgets/claim_report_table_widget.dart';
import 'package:em_signer_flutter/pages/claim_commission/app/views/widgets/show_dialog_box.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ClaimCommissionReportPage extends ConsumerWidget {
  const ClaimCommissionReportPage({super.key});

  static const List<String> filterOptions = [
    'Approved',
    'Rejected',
    'Paid',
    'Unpaid'
  ];

  FilterConfig _createClaimCommissionFilterConfig(WidgetRef ref) {
    final viewModel = ref.read(claimCommissionProvider.notifier);
    final state = ref.watch(claimCommissionProvider);

    bool isFilterSelected(String sectionId, String optionId) {
      if (state.activeFilters[sectionId] == null) return false;
      final sectionFilters = state.activeFilters[sectionId] as List<String>;
      return sectionFilters.contains(optionId);
    }

    return FilterConfig(
      sections: [
        FilterSection(
          id: 'date',
          title: 'Date',
          type: FilterType.date,
        ),
        FilterSection(
          id: 'status',
          title: 'Status',
          type: FilterType.checkbox,
          options: filterOptions
              .map((option) => FilterOption(
                    id: option,
                    label: option,
                    isSelected: isFilterSelected('status', option),
                  ))
              .toList(),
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
    final state = ref.watch(claimCommissionProvider);
    final viewModel = ref.read(claimCommissionProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      drawer: const CustomDrawer(selectedSection: DrawerSection.claimCommission,),
      body: SafeArea(
        child: Container(
          color: Colors.white,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeaderWidget(),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 24),
                      const Text(
                        "Commission report",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: AppColors.accentIndigo50,
                          border: Border.all(
                            color: AppColors.accentIndigo200,
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Unclaimed commission",
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.brandNeutral500,
                                  ),
                                ),
                                Text(
                                  "₹ ${state.unclaimedAmount.toStringAsFixed(0).replaceAllMapped(
                                        RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                                        (Match m) => '${m[1]},',
                                      )}",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            SolidButtonWidget(
                              label: "Claim",
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        const ClaimCommissionNoticePage(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      CustomeSearchBar(
                        onSearchChanged: viewModel.search,
                        hintText: 'Search by reference no., status, date',
                      ),
                      const SizedBox(height: 16),
                      CustomeFilters(
                        filterConfig: _createClaimCommissionFilterConfig(ref),
                        activeFilterCount: state.activeFilterCount,
                        appliedFilters: state.activeFilters,
                      ),
                      const SizedBox(height: 16),
                      CustomeTableControls(
                        itemsPerPage: state.itemsPerPage,
                        onItemsPerPageTap: () {
                          showItemsPerPageDialog(context, viewModel);
                        },
                        onDownloadTap: viewModel.downloadReport,
                      ),
                      const SizedBox(height: 16),
                      Expanded(
                        child: state.isLoading && state.allClaims.isEmpty
                            ? const Center(child: CircularProgressIndicator())
                            : ClaimReportTableWidget(
                                claims: state.paginatedClaims,
                              ),
                      ),
                      const SizedBox(height: 16),
                      CustomePagination(
                        currentPage: state.currentPage,
                        totalPages: state.totalPages,
                        onPreviousPage: viewModel.previousPage,
                        onNextPage: viewModel.nextPage,
                        onPageTap: viewModel.goToPage,
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
