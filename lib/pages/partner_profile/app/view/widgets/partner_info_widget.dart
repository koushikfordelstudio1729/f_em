import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/partner_profile/app/providers/partner_profile_provider.dart';
import 'package:em_signer_flutter/pages/partner_profile/app/view/widgets/partner_info_buttom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PartnerInfoWidget extends ConsumerWidget {
  const PartnerInfoWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(partnerProfileProvider);
    final viewmodel = ref.read(partnerProfileProvider.notifier);

    return Expanded(
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _buildSection(
            context: context,
            title: 'Personal information',
            items: state.personalInfo?.toSectionedData().first ?? [],
            onTap: () {
              openCustomBottomSheet(
                context: context,
                child: PartnerInfoBottomSheet(
                  sectionedData: state.personalInfo!.toSectionedData(),
                  title: 'Personal information',
                  onEdit: viewmodel.onPartnerPersonalInfoEdit,
                ),
              );
            },
          ),
          _buildSection(
            context: context,
            title: 'Business information',
            items: state.businessInfo?.toSectionedData().first ?? [],
            onTap: () {
              openCustomBottomSheet(
                context: context,
                child: PartnerInfoBottomSheet(
                  sectionedData: state.businessInfo!.toSectionedData(),
                  title: 'Business information',
                  onEdit: viewmodel.onPartnerBusinessInfoEdit,
                ),
              );
            },
          ),
          _buildSection(
            context: context,
            title: 'Banking information',
            items: state.bankingInfo?.toSectionedData().first ?? [],
            onTap: () {
              openCustomBottomSheet(
                context: context,
                child: PartnerInfoBottomSheet(
                  sectionedData: state.bankingInfo!.toSectionedData(),
                  title: 'Banking information',
                  onEdit: viewmodel.onPartnerBankingInfoEdit,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required BuildContext context,
    required String title,
    required List<InfoItem> items,
    required VoidCallback onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              B1Medium(text: title, color: AppColors.brandNeutral900),
              GestureDetector(
                onTap: onTap,
                child: B3Medium(
                  text: 'Edit details',
                  color: AppColors.brandPrimary600,
                ),
              ),
            ],
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: CustomInfoCard(items: items),
        ),
      ],
    );
  }
}
