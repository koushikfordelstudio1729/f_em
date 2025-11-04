import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/custom_drawer/custom_drawer.dart';
import 'package:em_signer_flutter/commons/components/custom_navbar/custom_navbar.dart';
import 'package:em_signer_flutter/commons/components/custome_pagination/custome_pagination.dart';
import 'package:em_signer_flutter/commons/components/custome_table_controls/custome_table_controls.dart';
import 'package:em_signer_flutter/commons/components/custome_table_controls/items_par_page_table_controls.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield_datepicker/custom_smart_date_picker.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/home_header_widget.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/providers/partner_dashboard_provider.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/view/widgets/dashboard_commission_widget.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/view/widgets/dashboard_stats_widget.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/view/widgets/loyalty_scheme_card.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/view/widgets/partner_account_manager_card.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/view/widgets/show_items_par_page_dialog.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/view/widgets/transactions_table_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PartnerDashboardPage extends ConsumerStatefulWidget {
  const PartnerDashboardPage({super.key});

  @override
  ConsumerState<PartnerDashboardPage> createState() =>
      _PartnerDashboardPageState();
}

class _PartnerDashboardPageState extends ConsumerState<PartnerDashboardPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(partnerDashboardProvider);
    final viewModel = ref.read(partnerDashboardProvider.notifier);

    if (state.isLoading) {
      return const Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: BackdropLoader(),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.brandPrimary100,
      drawer: const CustomDrawer(selectedSection: DrawerSection.dashboard,),
      body: SafeArea(
        child: Column(
          children: [
            // Navbar
            const HomeHeaderWidget(),
            // Main content
            Expanded(
              child: Container(
                color: Colors.white,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),

                      // Header + Date Picker
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: _buildHeaderFilter(context, ref),
                      ),
                      const SizedBox(height: 16),

                      // Stats widgets
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: DashboardStatsWidget(
                                title: 'Total applications',
                                value: state.totalApplications.toString(),
                                ytd: state.totalApplicationsYtd.toString(),
                                mtd: state.totalApplicationsMtd.toString(),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: DashboardStatsWidget(
                                title: 'Total sales',
                                value:
                                    '₹ ${state.totalSales.toStringAsFixed(2)}',
                                ytd:
                                    '₹ ${state.totalSalesYtd.toStringAsFixed(2)}',
                                mtd:
                                    '₹ ${state.totalSalesMtd.toStringAsFixed(2)}',
                                showInfo: true,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: DashboardCommissionWidget(),
                      ),

                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: buildAccountManagerCard(
                          name: state.accountName,
                          onCallTap: viewModel.onCallTap,
                          onEmailTap: viewModel.onEmailTap,
                          onWhatsappTap: viewModel.onWhatsappTap,
                        ),
                      ),

                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: LoyaltySchemeCard(
                          onReferDscApplication:
                              viewModel.onReferDscApplication,
                        ),
                      ),

                      const SizedBox(height: 24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              'Recent Pending Transactions (${state.totalItems})',
                              style: const TextStyle(
                                fontFamily: 'DM Sans',
                                fontWeight: FontWeight.w700,
                                fontSize: 16,
                                height: 1.4,
                                letterSpacing: 0,
                                color: Colors.black,
                              ),
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),
                      Padding(
                        padding: const EdgeInsets.only(left: 16, right: 16),
                        child: ItemsParPageTableControls(
                          itemsPerPage: state.itemsPerPage,
                          onItemsPerPageTap: () {
                            showItemsPerPageDialog(context, viewModel);
                          },
                        ),
                      ),

                      const SizedBox(height: 8),

                      if (state.errorMessage != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            margin: const EdgeInsets.only(bottom: 16),
                            decoration: BoxDecoration(
                              color: Colors.red.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.red.shade200),
                            ),
                            child: Text(
                              state.errorMessage!,
                              style: TextStyle(color: Colors.red.shade700),
                            ),
                          ),
                        ),

                      // Table Section (Left padding only, right can overflow)
                      Padding(
                        padding: const EdgeInsets.only(left: 0),
                        child: SizedBox(
                          height: 400,
                          child: Stack(
                            children: [
                              // Table content
                              Positioned.fill(
                                  child: state.isTableLoading &&
                                          state.paginatedTransactions.isEmpty
                                      ? const Center(
                                          child: CircularProgressIndicator())
                                      : Scrollbar(
                                          controller: _scrollController,
                                          thumbVisibility: true,
                                          child: SingleChildScrollView(
                                            scrollDirection: Axis.horizontal,
                                            child: TransactionsTableWidget(
                                              applications:
                                                  state.paginatedTransactions,
                                            ),
                                          ),
                                        )),
                              // Right-side gradient overlay
                              Positioned(
                                top: 0,
                                bottom: 0,
                                right: 0,
                                width: 30,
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
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeaderFilter(BuildContext context, WidgetRef ref) {
    final viewModel = ref.read(partnerDashboardProvider.notifier);
    final state = ref.watch(partnerDashboardProvider);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        B2Bold(
          text: 'Overview',
          color: AppColors.brandNeutral900,
        ),
        SmartDatePicker(
          value: state.currentDate,
          onChanged: (date) {
            viewModel.setCurrentDate(date);
          },
        ),
      ],
    );
  }
}
