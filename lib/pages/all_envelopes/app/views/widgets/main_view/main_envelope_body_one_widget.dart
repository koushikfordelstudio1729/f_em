import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/need_your_signature_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/waiting_for_others_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_count_provider.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

import '../../../../../../commons/components/connectivity/connectivity_provider.dart';
import '../../../../../../commons/constants/app_icons.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../../commons/presenters/providers/notification_service_provider.dart';

/// NOTE:
/// this File's Class is same as
/// lib/pages/all_envelopes/app/views/widgets/envelope_body_one_widget.dart
/// file's Class with the same code.
///
/// Also, Please Fix the file name to envelope_body_one_widget.dart

class EnvelopeBodyOneWidget extends ConsumerWidget {
  const EnvelopeBodyOneWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // final viewModel = ref.read(envelopesProvider.notifier);
    final summaryViewModel = ref.read(envelopePageProvider.notifier);
    final dashboardsummarystate = ref.watch(envelopePageProvider);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: InkWell(
            onTap: () {
              final isConnected = ref.watch(connectivityNotifierProvider);

              // Respond to connectivity changes
              if (!isConnected) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ref.read(notificationServiceProvider).showOfflineMessage(
                    context,
                    onRetry: () {
                      print('Retrying connection...');
                    },
                  );
                });
              }
              // print('On Tap is getting called');
              ref.refresh(needYourSignatureListProvider);
              ref.invalidate(isBulkSignEnabled);
              ref.read(statusProvider.notifier).state = "Need your signature";
              ref.read(allEnvelopesListProvider.notifier).updateStatus(
                  AppLocalizations.of(context)!.need_your_signature ??
                      "Need your signature",
                  context);
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const NeedYourSignatureWidget()));
            },
            // onTap:  callNeedYourSignatureWidget(),
            child: _buildActiveEnvelopegrid(
              svg_widget: SvgPicture.asset(
                AppIcons.needYourSignatureIcon,
                width: 24,
                height: 24,
              ),
              title: AppLocalizations.of(context)?.need_your_signature ??
                  'Need your signature',
              count: dashboardsummarystate.needYourSignatureSummaryCount,
            ),
            // onTap: callNeedYourSignatureWidget(),
          ),
        ),
        const SizedBox(
          width: 12,
        ),
        Expanded(
          child: InkWell(
            onTap: () {
              final isConnected = ref.watch(connectivityNotifierProvider);

              // Respond to connectivity changes
              if (!isConnected) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ref.read(notificationServiceProvider).showOfflineMessage(
                    context,
                    onRetry: () {
                      print('Retrying connection...');
                    },
                  );
                });
              }
              // context.pushNamed('WaitingforOthersWidget');
              ref.refresh(waitingforOthersListProvider);
              ref.read(statusProvider.notifier).state = "Waiting for others";
              ref.read(allEnvelopesListProvider.notifier).updateStatus(
                  AppLocalizations.of(context)!.waiting_for_others ??
                      "Waiting for others",
                  context);
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const WaitingForOthersWidget()));
            },
            child: _buildActiveEnvelopegrid(
              svg_widget: SvgPicture.asset(
                AppIcons.waitingForOthersIcon,
                width: 20.12,
                height: 24.1,
              ),
              title: AppLocalizations.of(context)?.waiting_for_others ??
                  'Waiting for others',
              count: dashboardsummarystate.waitingforOthersSummaryCount,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildActiveEnvelopegrid({
    required Widget svg_widget,
    required String title,
    required String count,
    String? badge,
  }) {
    return Container(
      padding: const EdgeInsetsDirectional.all(16),
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.brandNeutral200)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Center(
                child: svg_widget,
              ),
              const Spacer(),
              SvgPicture.asset(AppIcons.rightArrowIcon),
            ],
          ),
          const SizedBox(
            height: 12,
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              height: 1.4,
              color: AppColors.brandNeutral900,
              fontFamily: 'DM Sans',
            ),
          ),
          const SizedBox(
            height: 4,
          ),
          Row(
            children: [
              H1Bold(text: count),
              if (badge != null) ...[
                const SizedBox(
                  width: 8,
                ),
                Container(
                  padding: const EdgeInsetsDirectional.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accentPurple100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: B4Medium(
                    text: badge,
                    color: AppColors.accentPurple700,
                  ),
                )
              ]
            ],
          )
        ],
      ),
    );
  }
}
