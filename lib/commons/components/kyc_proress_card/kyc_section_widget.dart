import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/text_button_widget.dart';
import 'package:em_signer_flutter/commons/components/kyc_proress_card/widgets/cancel_kyc_application_buttomSheet.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/domain/entities/kyc_application_entity.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/providers/kyc_application_provider.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/app/views/widgets/step_item_with_line.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class KycSectionWidget extends ConsumerWidget {
  final bool passwordSet;
  final KycSectionEntity section;

  const KycSectionWidget({
    super.key,
    required this.passwordSet,
    required this.section,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final expandedIds = ref.watch(
        kycApplicationViewmodelProvider.select((s) => s.expandedSectionIds));
    final isExpanded = expandedIds.contains(section.id);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => ref
                .read(kycApplicationViewmodelProvider.notifier)
                .toggleSectionExpanded(section.id),
            child: _buildSectionHeader(isExpanded),
          ),
          if (isExpanded) ...[
            if (section.isCancelled) _buildCancellationNotice(context),
            _buildStepsList(),
            if (section.title.contains('KYC')) _buildKycHistoryLink(),
            if (section.showButton) _buildActionButton(context),
          ],
        ],
      ),
    );
  }

  Widget _buildSectionHeader(bool isExpanded) {
    return Container(
      color: const Color(0xFFF7E3FF),
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(AppImages.hourGlass, width: 24, height: 24),
          const SizedBox(width: 4),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                B1Medium(text: section.title, color: AppColors.brandNeutral900),
                const SizedBox(height: 4),
                B4Medium(
                  text: '${section.completed}/${section.total} completed',
                  color: AppColors.brandNeutral600,
                ),
              ],
            ),
          ),
          SvgPicture.asset(
            isExpanded ? AppIcons.upArrowIcon : AppIcons.downArrowIcon,
          ),
        ],
      ),
    );
  }

  Widget _buildCancellationNotice(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 13,
      ),
      decoration: ShapeDecoration(
        color: const Color(0xFFFFF6F1),
        shape: DashedBorder(
          color: const Color(0xFFFDAB7A),
          dashWidth: 5,
          dashSpace: 6,
          strokeWidth: 1,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                B4Medium(
                  text: 'In the event of rejection,',
                  color: AppColors.brandNeutral900,
                ),
                const SizedBox(height: 4),
                B4Medium(
                  text: 'your payment for this\napplication will be refunded',
                  color: AppColors.brandNeutral900,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          OutlinedButton(
            onPressed: () {
              openCustomBottomSheet(
                  context: context,
                  child: CancelKycApplicationButtomsheet(
                    onButtonPressed: context.pop,
                    onKycCancelled: context.pop,
                  ));
            },
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.stateRed700,
              side: const BorderSide(color: AppColors.stateRed700),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: const Text('Cancel application'),
          ),
        ],
      ),
    );
  }

  Widget _buildStepsList() {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          for (int i = 0; i < section.steps.length; i++)
            StepItemWithLine(
              step: section.steps[i],
              showLine: i < section.steps.length - 1,
              isLast: i == section.steps.length - 1,
            ),
        ],
      ),
    );
  }

  Widget _buildKycHistoryLink() {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: Align(
        alignment: Alignment.centerRight,
        child: TextButtonWidget(
          label: 'KYC history',
          onPressed: () {},
          labelColor: AppColors.brandPrimary600,
        ),
      ),
    );
  }

  Widget _buildActionButton(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      width: double.infinity,
      child: SolidButtonWidget(
        label: passwordSet ? 'Download' : 'Verify eSign',
        onPressed: () {
          if (passwordSet) {
            context.push('/download-certificate');
          } else {
            context.push('/kyc-enrolment-verify-esign');
          }
        },
      ),
    );
  }
}
