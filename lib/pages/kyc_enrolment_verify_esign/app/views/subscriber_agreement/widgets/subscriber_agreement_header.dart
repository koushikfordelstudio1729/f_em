import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_provider.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_state.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/views/subscriber_agreement/subscriber_agreement_viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SubscriberAgreementHeader extends ConsumerWidget {
  final VoidCallback onBackPressed;

  const SubscriberAgreementHeader({
    super.key,
    required this.onBackPressed,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(subscriberAgreementViewmodelProvider);
    final viewmodel = ref.read(subscriberAgreementViewmodelProvider.notifier);

    final agreements = state.agreements ?? [];
    final index = state.currentAgreement - 1;

    final hasValidAgreement =
        agreements.isNotEmpty && index >= 0 && index < agreements.length;

    final header =
        hasValidAgreement ? agreements[index].header ?? '' : 'No Header';
    final description = hasValidAgreement
        ? agreements[index].description ?? ''
        : 'No Description';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              GestureDetector(
                onTap: onBackPressed,
                child: SvgPicture.asset(
                  AppIcons.leftArrowIcon,
                  width: 24,
                  height: 24,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            header,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            description,
            style: const TextStyle(fontSize: 14),
          ),
          const SizedBox(height: 16),
          if (hasValidAgreement)
            DocumentInfoRow(
              state: state,
              viewmodel: viewmodel,
            ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

class DocumentInfoRow extends StatelessWidget {
  final SubscriberAgreementState state;
  final SubscriberAgreementViewmodel viewmodel;

  const DocumentInfoRow({
    super.key,
    required this.state,
    required this.viewmodel,
  });

  @override
  Widget build(BuildContext context) {
    final agreements = state.agreements ?? [];
    final index = state.currentAgreement - 1;
    final fileName =
        (agreements.isNotEmpty && index >= 0 && index < agreements.length)
            ? agreements[index].fileName ?? 'Unnamed Document'
            : 'No File';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          fileName,
          style: const TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 16,
          ),
        ),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 6,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: AppColors.brandPrimary50,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                '${state.currentPage ?? 0}/${state.totalPages ?? 0}',
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: AppColors.brandPrimary700,
                ),
              ),
            ),
            const SizedBox(width: 4),
            GestureDetector(
              onTap: viewmodel.handlePageDown,
              child: SvgPicture.asset(
                AppIcons.downArrowIcon,
                width: 16,
                height: 16,
              ),
            ),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: viewmodel.handleDownlaod,
              child: SvgPicture.asset(
                AppIcons.downloadIcon,
                width: 20,
                height: 20,
              ),
            ),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: viewmodel.handleMerge,
              child: SvgPicture.asset(
                AppIcons.mergeIcon,
                width: 20,
                height: 20,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
