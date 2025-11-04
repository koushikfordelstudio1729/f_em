import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/providers/kyc_application_provider.dart';

class KycTabBar extends ConsumerWidget {
  const KycTabBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(kycApplicationViewmodelProvider);
    final selectedTab = ref.watch(kycApplicationViewmodelProvider
        .select((state) => state.selectedTabIndex));
    final viewmodel = ref.read(kycApplicationViewmodelProvider.notifier);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColors.brandNeutral200,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          _buildTabItem(
            text: "Active",
            isActive: selectedTab == 0,
            onTap: () => viewmodel.changeTab(0),
          ),
          const SizedBox(width: 16),
          _buildTabItem(
            text: 'Current (${state.applications?.length ?? 0})',
            isActive: selectedTab == 1,
            onTap: () => viewmodel.changeTab(1),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem({
    required String text,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: isActive
            ? const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.brandPrimary600,
                    width: 2,
                  ),
                ),
              )
            : null,
        child: B3Medium(
          text: text,
          color:
              isActive ? AppColors.brandPrimary600 : AppColors.brandNeutral700,
        ),
      ),
    );
  }
}
