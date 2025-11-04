import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/envelopes_header.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/all_envelopes_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/completed_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/declined_envelope_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/drafts_envelopes_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/inactive_envelopes_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/purged_envelopes_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/recalled_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/envelopes_types/voided_envelopes_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/envelope_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../commons/components/connectivity/connectivity_provider.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../../../../commons/presenters/providers/notification_service_provider.dart';
import '../../../providers/envelope_count_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Please Fix the file name to other_types_envelopes.dart

class OtherTypesEnvelopes extends ConsumerWidget {
  const OtherTypesEnvelopes({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.read(envelopePageProvider.notifier);
    final dashboardsummarystate = ref.watch(envelopePageProvider);

    final items = [
      (EnvelopeItem(
          title: AppLocalizations.of(context)?.all_envelopes ?? 'All envelopes',
          icon: SvgPicture.asset(
            AppIcons.allenvelopesIcon,
            width: 20,
            height: 20,
          ),
          count: dashboardsummarystate.getAllSummaryCount)),
      (EnvelopeItem(
          title: AppLocalizations.of(context)?.drafts ?? 'Drafts',
          icon: SvgPicture.asset(
            AppIcons.draftsIcon,
            width: 20,
            height: 20,
          ),
          count: dashboardsummarystate.getDraftsSummaryCount)),
      (EnvelopeItem(
          title: AppLocalizations.of(context)?.completed ?? 'Completed',
          icon: SvgPicture.asset(
            AppIcons.completedIcon,
            width: 20,
            height: 20,
          ),
          count: dashboardsummarystate.completedSummaryCount)),
      (EnvelopeItem(
          title: AppLocalizations.of(context)?.voided ?? 'Voided',
          icon: SvgPicture.asset(
            AppIcons.voidedIcon,
            width: 20,
            height: 20,
          ),
          count: dashboardsummarystate.getVoidedSummaryCount)),
      (EnvelopeItem(
          title: AppLocalizations.of(context)?.declined ?? 'Declined',
          icon: SvgPicture.asset(
            AppIcons.declinedIcon,
            width: 20,
            height: 20,
          ),
          count: dashboardsummarystate.getDeclinedSummaryCount)),
      (EnvelopeItem(
          title: AppLocalizations.of(context)?.recalled ?? 'Recalled',
          icon: SvgPicture.asset(
            AppIcons.recalledIcon,
            width: 20,
            height: 20,
          ),
          count: dashboardsummarystate.getRecalledSummaryCount)),
      (EnvelopeItem(
          title: AppLocalizations.of(context)?.inactive ?? 'Recalled',
          icon: SvgPicture.asset(
            AppIcons.inactiveIcon,
            width: 20,
            height: 20,
          ),
          count: dashboardsummarystate.getInactiveSummaryCount)),
      (EnvelopeItem(
          title: AppLocalizations.of(context)?.purged ?? 'Purged',
          icon: SvgPicture.asset(
            AppIcons.purgedIcon,
            width: 20,
            height: 20,
          ),
          count: dashboardsummarystate.getpurgedSummaryCount))
    ];

    return Column(
      children: items.map((item) {
        return _buildEnvelopeListItem(
          title: item.title,
          widget: item.icon,
          // count: item.count,
          context: context,
          ref: ref,
        );
      }).toList(),
    );
  }

  Widget _buildEnvelopeListItem(
      {required String title,
      required Widget widget,
      // required String count,
      required BuildContext context,
      required WidgetRef ref}) {
    return Container(
      margin: const EdgeInsetsDirectional.only(bottom: 12),
      decoration: BoxDecoration(
          color: AppColors.brandNeutral100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.brandNeutral100)),
      child: ListTile(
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
          _onClickEvent(title, context, ref);
        },
        // leading: Center( child: widget,),
        leading: widget,

        title: B3Medium(text: title),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(
              width: 4,
            ),
            SvgPicture.asset(
              AppIcons.rightArrowIcon,
              width: 20,
              height: 20,
            ),
          ],
        ),
      ),
    );
  }

  void _onClickEvent(String status, BuildContext context, WidgetRef ref) {
    if (status == AppLocalizations.of(context)!.completed) {
      ref.read(statusProvider.notifier).state =
          AppLocalizations.of(context)!.completed ?? "Completed";
      ref.read(allEnvelopesListProvider.notifier).updateStatus(
          AppLocalizations.of(context)!.completed ?? "Completed", context);
      ref.refresh(completedListProvider);
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => const CompletedWidget()));
    } else if (status == AppLocalizations.of(context)!.all_envelopes) {
      ref.read(statusProvider.notifier).state =
          AppLocalizations.of(context)!.all_envelopes ?? "All envelopes";
      ref.read(allEnvelopesListProvider.notifier).updateStatus(
          AppLocalizations.of(context)!.all_envelopes ?? "All envelopes",
          context);
      ref.refresh(allEnvelopesListProvider);
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => const AllEnvelopesWidget()));
    } else if (status == AppLocalizations.of(context)!.declined) {
      ref.read(statusProvider.notifier).state =
          AppLocalizations.of(context)!.declined ?? "Declined";
      ref.read(allEnvelopesListProvider.notifier).updateStatus(
          AppLocalizations.of(context)!.declined ?? "Declined", context);
      ref.refresh(declinedListProvider);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const DeclinedEnvelopeWidget()));
    } else if (status == AppLocalizations.of(context)!.recalled) {
      ref.read(statusProvider.notifier).state =
          AppLocalizations.of(context)!.recalled ?? "Recalled";
      ref.read(allEnvelopesListProvider.notifier).updateStatus(
          AppLocalizations.of(context)!.recalled ?? "Recalled", context);
      ref.refresh(recalledListProvider);
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => const RecalledWidget()));
    } else if (status == AppLocalizations.of(context)!.voided) {
      ref.read(statusProvider.notifier).state =
          AppLocalizations.of(context)!.voided ?? "Voided";
      ref.read(allEnvelopesListProvider.notifier).updateStatus(
          AppLocalizations.of(context)!.voided ?? "Voided", context);
      ref.refresh(voidedListProvider);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const VoidedEnvelopesWidget()));
    } else if (status == AppLocalizations.of(context)!.purged) {
      ref.read(statusProvider.notifier).state =
          AppLocalizations.of(context)!.purged ?? "Purged";
      ref.read(allEnvelopesListProvider.notifier).updateStatus(
          AppLocalizations.of(context)!.purged ?? "Purged", context);
      ref.refresh(purgedListProvider);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const PurgedEnvelopesWidget()));
    } else if (status == AppLocalizations.of(context)!.inactive) {
      ref.read(statusProvider.notifier).state =
          AppLocalizations.of(context)!.inactive ?? "Inactive";
      ref.read(allEnvelopesListProvider.notifier).updateStatus(
          AppLocalizations.of(context)!.inactive ?? "Inactive", context);
      ref.refresh(inactiveListProvider);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const InactiveEnvelopesWidget()));
    } else if (status == AppLocalizations.of(context)!.drafts) {
      ref.read(statusProvider.notifier).state =
          AppLocalizations.of(context)!.drafts ?? "Drafts";
      ref.read(allEnvelopesListProvider.notifier).updateStatus(
          AppLocalizations.of(context)!.drafts ?? "Drafts", context);
      ref.refresh(draftsListProvider);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => const DraftsEnvelopesWidget()));
    }
  }
}
