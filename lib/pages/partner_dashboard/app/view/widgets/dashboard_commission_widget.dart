import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/partner_dashboard/app/providers/partner_dashboard_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

String formatCurrency(num value) {
  return value.toStringAsFixed(2).replaceAllMapped(
    RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
    (Match m) => '${m[1]},',
  );
}

class DashboardCommissionWidget extends ConsumerWidget {
  const DashboardCommissionWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(partnerDashboardProvider);
    final viewModel = ref.read(partnerDashboardProvider.notifier);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        border: Border.all(color: const Color(0x1A56DB26), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1C1B4BB9),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: const Color(0xFFD8DFE9),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Center(
                  child: SvgPicture.asset(
                    AppIcons.layerCubeIcon,
                    height: 18,
                    width: 17,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Total commission (MTD)',
                          style: TextStyle(
                            fontSize: 13,
                            color: Color(0xFF758295),
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 10.0),
                          child: SvgPicture.asset(
                            AppIcons.infoIcon,
                            width: 16,
                          )),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '₹ ${formatCurrency(state.totalCommission)}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        fontFamily: 'DM Sans',
                        color: Color(0xFF2C405D),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Commission Breakdown
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F9FC),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Column(
                children: [
                _BreakdownRow('Your commission:', '₹ ${formatCurrency(state.yourCommission)}'),
                const SizedBox(height: 8),
                _BreakdownRow('Reference commission:', '₹ ${formatCurrency(state.referenceCommission)}'),
                const SizedBox(height: 8),
                _BreakdownRow('Tier commission:', '₹ ${formatCurrency(state.tierCommission)}'),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Unclaimed Commission Row
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F5FF),
              borderRadius: BorderRadius.circular(8.0),
              border:
                  Border.all(color: Colors.indigo.shade200.withOpacity(0.5)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1C1B4BB9),
                  blurRadius: 12,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Unclaimed commission',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '₹ ${formatCurrency(state.unclaimedCommission)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF1B1D38),
                        ),
                      ),
                    ],
                  ),
                ),
                ElevatedButton(
                  onPressed: viewModel.handleClaimCommission,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.brandPrimary600,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                    child: const Text(
                    'Claim',
                    style: TextStyle(
                      color: AppColors.brandNeutral50,
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      height: 1.4),
                    ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _BreakdownRow extends StatelessWidget {
  final String label;
  final String amount;

  const _BreakdownRow(this.label, this.amount);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF758295),
              fontWeight: FontWeight.w400,
              height: 1.5,
              fontFamily: 'DM Sans',
            ),
          ),
        ),
        Text(
          amount,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            fontFamily: 'DM Sans',
            color: Color(0xFF2C405D),
          ),
        ),
      ],
    );
  }
}
