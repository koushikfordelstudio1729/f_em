import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_count_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/inactive_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/custom_bottom_sheet_all_envelopes.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_custom_bottom_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Please Fix the file name to envelope_first_view_widget.dart

final isStatusChangedProvider = StateProvider<bool>((ref) => false);

class EnvelopeFirstViewWidget extends ConsumerWidget {
  final String status_str;

  const EnvelopeFirstViewWidget({
    super.key,
    required this.status_str,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Use watch instead of read for reactive updates
    final currentStatus = ref.watch(statusProvider);
    final filterCount = ref.watch(countProvider);
    final isStatusChanged = ref.watch(isStatusChangedProvider);

    return Padding(
      padding: const EdgeInsetsDirectional.all(12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            _buildFilterIcon(
              currentStatus,
              filterCount,
              context,
              ref,
            ),
            const SizedBox(width: 4),
            ..._buildStatusSpecificWidgets(
              currentStatus,
              isStatusChanged,
              context,
              ref,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterIcon(
    String status,
    int filterCount,
    BuildContext context,
    WidgetRef ref,
  ) {
    return GestureDetector(
      onTap: () => _showFilterSheet(context, ref, status, "Initiation date"),
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(
          vertical: 8,
          horizontal: 12,
        ),
        decoration: BoxDecoration(
          color: AppColors.brandSecondary200,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(AppIcons.silderHorizontalIcon),
            if (filterCount > 0) ...[
              const SizedBox(width: 4),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.redAccent,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  filterCount.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Widget> _buildStatusSpecificWidgets(
    String status,
    bool isStatusChanged,
    BuildContext context,
    WidgetRef ref,
  ) {
    switch (status) {
      case 'Need your signature':
      case 'Waiting for others':
        return [
          _buildStatusItem(
              AppLocalizations.of(context)!.last_signed_reviewed_by ??
                  'Last signed/reviewed by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_by ?? 'Initiated by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_on ?? 'Initiation date',
              status,
              context,
              ref),
        ];
      case 'All envelopes':
        return [
          _buildStatusItem(AppLocalizations.of(context)!.status ?? 'Status',
              status, context, ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_by ?? 'Initiated by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_on ?? 'Initiation date',
              status,
              context,
              ref),
        ];
      case 'Completed':
        return [
          // _buildStatusItem(AppLocalizations.of(context)!.completed ?? 'Completed', status, context, ref),
          // const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.completed_on ?? 'Completed date',
              status,
              context,
              ref),
          // const SizedBox(width: 12),
          // _buildStatusItem(
          //     AppLocalizations.of(context)!.completed_by ?? 'Completed by',
          //     status,
          //     context,
          //     ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_by ?? 'Initiated by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_on ?? 'Initiation date',
              status,
              context,
              ref),
        ];
      case 'Inactive':
        return [
          // _buildStatusItem(AppL'Inactive', status, context, ref),
          // const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.inactived_by ?? 'Inactived by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.inactived_on ?? 'Inactived date',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_by ?? 'Initiated by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_on ?? 'Initiation date',
              status,
              context,
              ref),
        ];
      case 'Declined':
        return [
          // _buildStatusItem('Declined', status, context, ref),
          // const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.declined_by ?? 'Declined by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.declined_on ?? 'Declined on',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_by ?? 'Initiated by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_on ?? 'Initiation date',
              status,
              context,
              ref),
        ];
      case 'Recalled':
        return [
          // _buildStatusItem(AppLocalizations.of(context)!.recalled ?? 'Recalled', status, context, ref),
          // const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.recalled_by ?? 'Recalled by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.recalled_on ?? 'Recalled on',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_by ?? 'Initiated by',
              status,
              context,
              ref),
          const SizedBox(width: 12),
          _buildStatusItem(
              AppLocalizations.of(context)!.initiated_on ?? 'Initiation date',
              status,
              context,
              ref),
        ];
      default:
        return [];
    }
  }

  Widget _buildStatusItem(
    String content,
    String status,
    BuildContext context,
    WidgetRef ref,
  ) {
    return GestureDetector(
      onTap: () => _handleStatusTap(content, status, context, ref),
      child: Container(
        padding: const EdgeInsetsDirectional.symmetric(
          vertical: 2,
          horizontal: 8,
        ),
        decoration: BoxDecoration(
          color: AppColors.brandSecondary200,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          children: [
            B4Medium(text: content),
            SvgPicture.asset(
              AppIcons.downArrowIcon,
              colorFilter: const ColorFilter.mode(
                AppColors.brandSecondary500,
                BlendMode.srcIn,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleStatusTap(
    String content,
    String status,
    BuildContext context,
    WidgetRef ref,
  ) async {
    try {
      final isStatusChanged = ref.read(isStatusChangedProvider);
      if ((content == AppLocalizations.of(context)!.status ||
              content == AppLocalizations.of(context)!.completed ||
              content == AppLocalizations.of(context)!.declined ||
              content == AppLocalizations.of(context)!.recalled ||
              content == AppLocalizations.of(context)!.inactive) &&
          (status == AppLocalizations.of(context)!.all_envelopes ||
              isStatusChanged)) {
        await _showStatusSheet(context, ref);
      } else if (status != content) {
        ref
            .read(filterProvider.notifier)
            .setFilterBasedOnStatus(status, context);
        ref
            .read(filterProvider.notifier)
            .updateFilter(content, status, context);
        await _showFilterSheet(context, ref, status, content);
      }
    } catch (e, stackTrace) {
      print('Error handling status tap: $e\n$stackTrace');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text(AppLocalizations.of(context)
                      ?.unable_to_process_status_action ??
                  'Unable to process status action')),
        );
      }
    }
  }

  Future<void> _showFilterSheet(
    BuildContext context,
    WidgetRef ref,
    String status,
    String content,
  ) async {
    if (!context.mounted) return;
    ref.read(filterProvider.notifier).setFilterBasedOnStatus(status, context);
    ref.read(filterProvider.notifier).updateFilter(content, status, context);
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => const FilterBottomSheet(),
    );
  }

  Future<void> _showStatusSheet(BuildContext context, WidgetRef ref) async {
    if (!context.mounted) return;

    await showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      backgroundColor: Colors.white,
      builder: (context) => CustomBottomSheet(
        items: _buildStatusItems(context, ref),
      ),
    );
  }

  List<BottomSheetItem> _buildStatusItems(BuildContext context, WidgetRef ref) {
    return [
      BottomSheetItem(
        title: AppLocalizations.of(context)!.all_envelopes ?? "All envelopes",
        icon: AppIcons.envelopeIcon,
        onTap: () => _handleAllEnvelopesSelection(context, ref),
      ),
      BottomSheetItem(
        title: AppLocalizations.of(context)!.completed ?? "Completed",
        icon: AppIcons.completedEnvelopeIcon,
        onTap: () => _handleCompletedSelection(context, ref),
      ),
      BottomSheetItem(
        title: AppLocalizations.of(context)!.declined ?? "Declined",
        icon: AppIcons.declineddocIcon,
        onTap: () => _handleDeclinedSelection(context, ref),
      ),
      BottomSheetItem(
        title: AppLocalizations.of(context)!.recalled ?? "Recalled",
        icon: AppIcons.recalleddocIcon,
        onTap: () => _handleRecalledSelection(context, ref),
      ),
      BottomSheetItem(
        title: AppLocalizations.of(context)!.inactive ?? "Inactive",
        icon: AppIcons.inactiveIcon,
        onTap: () => _handleInactiveSelection(context, ref),
      ),
    ];
  }

  void _handleAllEnvelopesSelection(BuildContext context, WidgetRef ref) {
    ref.read(isStatusChangedProvider.notifier).state = true;
    Navigator.pop(context);

    final count = ref.read(countProvider);
    if (count > 0) {
      ref.read(countProvider.notifier).reset();
    }

    ref.read(allEnvelopesListProvider.notifier)
      ..clearList()
      ..updateStatus(AppLocalizations.of(context)!.all_envelopes, context)
      ..getAllEnvelopesList();

    ref.read(statusProvider.notifier).state =
        AppLocalizations.of(context)!.all_envelopes;
  }

  void _handleCompletedSelection(BuildContext context, WidgetRef ref) {
    ref.read(isStatusChangedProvider.notifier).state = true;
    Navigator.pop(context);

    final count = ref.read(countProvider);
    if (count == 0) {
      ref.read(countProvider.notifier).increment();
    }

    final completedListState = ref.read(completedListProvider);
    ref.read(allEnvelopesListProvider.notifier)
      ..clearList()
      ..updateStatus(AppLocalizations.of(context)!.completed, context)
      ..updateWithCompletedList(completedListState.entitiesList);

    ref.read(statusProvider.notifier).state =
        AppLocalizations.of(context)!.completed;
  }

  void _handleDeclinedSelection(BuildContext context, WidgetRef ref) {
    ref.read(isStatusChangedProvider.notifier).state = true;
    Navigator.pop(context);

    final count = ref.read(countProvider);
    if (count == 0) {
      ref.read(countProvider.notifier).increment();
    }

    final declinedListState = ref.read(declinedListProvider);
    ref.read(allEnvelopesListProvider.notifier)
      ..clearList()
      ..updateStatus(AppLocalizations.of(context)!.declined, context)
      ..updateWithCompletedList(declinedListState.entitiesList);

    ref.read(statusProvider.notifier).state =
        AppLocalizations.of(context)!.declined;
  }

  void _handleRecalledSelection(BuildContext context, WidgetRef ref) {
    ref.read(isStatusChangedProvider.notifier).state = true;
    Navigator.pop(context);

    final count = ref.read(countProvider);
    if (count == 0) {
      ref.read(countProvider.notifier).increment();
    }

    final recalledListState = ref.read(recalledListProvider);
    ref.read(allEnvelopesListProvider.notifier)
      ..clearList()
      ..updateStatus(AppLocalizations.of(context)!.recalled, context)
      ..updateWithCompletedList(recalledListState.entitiesList);

    ref.read(statusProvider.notifier).state =
        AppLocalizations.of(context)!.recalled;
  }

  void _handleInactiveSelection(BuildContext context, WidgetRef ref) {
    ref.read(isStatusChangedProvider.notifier).state = true;
    Navigator.pop(context);

    final count = ref.read(countProvider);
    if (count == 0) {
      ref.read(countProvider.notifier).increment();
    }

    final inactiveState = ref.read(inactiveListProvider);
    ref.read(allEnvelopesListProvider.notifier)
      ..clearList()
      ..updateStatus(AppLocalizations.of(context)!.inactive, context)
      ..updateWithCompletedList(inactiveState.entitiesList!);

    ref.read(statusProvider.notifier).state =
        AppLocalizations.of(context)!.inactive;
  }
}
