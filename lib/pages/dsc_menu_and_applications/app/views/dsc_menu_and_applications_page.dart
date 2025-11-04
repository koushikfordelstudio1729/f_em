import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/custom_drawer/custom_drawer.dart';
import 'package:em_signer_flutter/commons/components/custom_navbar/custom_navbar.dart';
import 'package:em_signer_flutter/commons/components/custome_filters/custome_filters.dart';
import 'package:em_signer_flutter/commons/components/custome_filters/filter_config_class.dart';
import 'package:em_signer_flutter/commons/components/custome_pagination/custome_pagination.dart';
import 'package:em_signer_flutter/commons/components/custome_search_bar/custome_search_bar.dart';
import 'package:em_signer_flutter/commons/components/custome_table_controls/custome_table_controls.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/viewmodels/dsc_kyc_foreign_organisation_state.dart';
import 'package:em_signer_flutter/pages/dsc_menu_and_applications/app/providers/dsc_menu_and_applications_provider.dart';
import 'package:em_signer_flutter/pages/dsc_menu_and_applications/app/views/widgets/dsc_menu_and_applications_widget.dart';
import 'package:em_signer_flutter/pages/dsc_menu_and_applications/app/views/widgets/show_dialog_box.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DscMenuAndApplicationsPage extends ConsumerWidget {
  const DscMenuAndApplicationsPage({super.key});

  FilterConfig _createDscFilterConfig(WidgetRef ref) {
    final viewModel = ref.read(dscMenuAndApplicationsProvider.notifier);
    final state = ref.watch(dscMenuAndApplicationsProvider);

    return FilterConfig(
      sections: [
        FilterSection(
          id: 'date',
          title: 'Date',
          type: FilterType.date,
        ),
        FilterSection(
          id: 'category',
          title: 'Category',
          type: FilterType.checkbox,
          options: [
            FilterOption(
              id: 'organisation',
              label: 'Organisation',
              isSelected: _isFilterSelected(
                  state.activeFilters, 'category', 'organisation'),
            ),
            FilterOption(
              id: 'individual',
              label: 'Individual',
              isSelected: _isFilterSelected(
                  state.activeFilters, 'category', 'individual'),
            ),
          ],
        ),
        FilterSection(
          id: 'product_type',
          title: 'Product type',
          type: FilterType.checkbox,
          options: [
            FilterOption(
              id: 'class3_general_1',
              label: 'Class 3 – General 1 Year',
              isSelected: _isFilterSelected(
                  state.activeFilters, 'product_type', 'class3_general_1'),
            ),
            FilterOption(
              id: 'class3_general_2',
              label: 'Class 3 - General 2 Year',
              isSelected: _isFilterSelected(
                  state.activeFilters, 'product_type', 'class3_general_2'),
            ),
            FilterOption(
              id: 'class3_dgft_1',
              label: 'Class 3 - DGFT 1 Year',
              isSelected: _isFilterSelected(
                  state.activeFilters, 'product_type', 'class3_dgft_1'),
            ),
            FilterOption(
              id: 'class3_dgft_2',
              label: 'Class 3 - DGFT 2 Year',
              isSelected: _isFilterSelected(
                  state.activeFilters, 'product_type', 'class3_dgft_2'),
            ),
            FilterOption(
              id: 'dgft_2',
              label: 'DGFT 2 Year',
              isSelected: _isFilterSelected(
                  state.activeFilters, 'product_type', 'dgft_2'),
            ),
            FilterOption(
              id: 'dgft_3',
              label: 'DGFT 3 Year',
              isSelected: _isFilterSelected(
                  state.activeFilters, 'product_type', 'dgft_3'),
            ),
          ],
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

  bool _isFilterSelected(
      Map<String, dynamic> activeFilters, String sectionId, String optionId) {
    if (activeFilters[sectionId] == null) return false;
    final sectionFilters = activeFilters[sectionId] as List<String>;
    return sectionFilters.contains(optionId);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dscMenuAndApplicationsProvider);
    final viewModel = ref.read(dscMenuAndApplicationsProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      drawer: const CustomDrawer(selectedSection: DrawerSection.applications,),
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
                        "DSC applications",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xFFFBF1FF),
                          border: Border.all(
                            color: const Color(0xFFF7E3FF),
                            width: 1,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            B1Medium(text: "Loyalty scheme"),
                            const SizedBox(height: 4),
                            B4Medium(
                              text:
                                  "5% extra commission will be paid on DSC base price once the specified quarterly target count of is achieved",
                            ),
                            const SizedBox(height: 11),
                            Row(
                              children: [
                                B4Medium(
                                  text: "Application processed:",
                                ),
                                const Text(
                                  "17/250",
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AppColors.brandNeutral800,
                                  ),
                                )
                              ],
                            ),
                            const SizedBox(height: 20),
                            Container(
                              color: Colors.white,
                              width: double.infinity,
                              child: OutlinedButtonWidget(
                                label: "Refer DSC application",
                                onPressed: () {
                                  context.push(
                                    '/partner-portal-page',
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      CustomeSearchBar(
                        onSearchChanged: viewModel.search,
                        hintText: 'Search by name, order no., product type',
                      ),
                      const SizedBox(height: 16),
                      CustomeFilters(
                        filterConfig: _createDscFilterConfig(ref),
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
                        child: state.isLoading && state.allApplications.isEmpty
                            ? const Center(child: CircularProgressIndicator())
                            : DscMenuAndApplicationsWidget(
                                applications: state.paginatedApplications,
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
