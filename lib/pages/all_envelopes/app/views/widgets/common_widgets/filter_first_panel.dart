import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_completeddatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_declinedbycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_declineddatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_expiry_datecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_inactivebycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_inactivedatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_initiationbycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_initiationdatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_lastsigned/reviewedbycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_recalledbycontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_recalleddatecontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_statuscontent.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_templatecontent.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FilterListPanel extends ConsumerStatefulWidget {
  const FilterListPanel({
    super.key,
  });

  @override
  FilterListPanelState createState() => FilterListPanelState();
}

class FilterListPanelState extends ConsumerState<FilterListPanel> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Accessing the filters from Riverpod using ref.watch
    final filters = ref.watch(filterProvider);
    final status = ref.watch(statusProvider);

    return ListView(
      children: [
        if (status == AppLocalizations.of(context)!.all_envelopes) ...[],
        if (status == AppLocalizations.of(context)!.need_your_signature ||
            status == AppLocalizations.of(context)!.waiting_for_others) ...[
          buildFilterOption(
              AppLocalizations.of(context)?.last_signed_reviewed_by ??
                  "Last signed/reviewed by",
              filters["Last signed/reviewed by"]!),
        ],
        if (status == AppLocalizations.of(context)!.completed) ...[
          buildFilterOption(
              AppLocalizations.of(context)?.completed_on ?? "Completed date",
              filters["Completed date"]!),
          // buildFilterOption(
          //   AppLocalizations.of(context)?.status ?? "Status",
          //   filters[AppLocalizations.of(context)?.status]!,
          // )
        ],
        if (status == AppLocalizations.of(context)?.inactive) ...[
          buildFilterOption(
            AppLocalizations.of(context)?.inactived_on ?? "Inactived date",
            filters[AppLocalizations.of(context)?.inactived_on]!,
          ),
          buildFilterOption(
            AppLocalizations.of(context)?.inactived_by ?? "Inactived by",
            filters[AppLocalizations.of(context)?.inactived_by]!,
          ),
        ],
        if (status == AppLocalizations.of(context)?.declined) ...[
          buildFilterOption(
            AppLocalizations.of(context)?.declined_on ?? "Declined date",
            filters[AppLocalizations.of(context)?.declined_on]!,
          ),
          buildFilterOption(
            AppLocalizations.of(context)?.declined_by ?? "Declined by",
            filters[AppLocalizations.of(context)?.declined_by]!,
          ),
        ],
        if (status == AppLocalizations.of(context)?.recalled) ...[
          buildFilterOption(
            AppLocalizations.of(context)?.recalled_on ?? "Recalled date",
            filters[AppLocalizations.of(context)?.recalled_on]!,
          ),
          buildFilterOption(
            AppLocalizations.of(context)?.recalled_by ?? "Recalled by",
            filters[AppLocalizations.of(context)?.recalled_by]!,
          ),
        ],
        //Add common filters after specific filters
        ...buildCommonFilters(),
      ],
    );
  }

  // This method assumes a function to build filter options
  Widget buildFilterOption(
    String title,
    bool isSelected,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 5.0),
      child: GestureDetector(
        onTap: () {
          // Toggle filter selection
          //onChanged(!isSelected);
          //ref.read(fromDateProvider.notifier).state = null; // Clear from date
          //ref.read(toDateProvider.notifier).state = null;
          ref.read(filterProvider.notifier).toggleFilter(title);
        },
        child: Row(
          children: [
            Transform.translate(
              offset: const Offset(-6, 0), // Adjust the container's position
              child: Container(
                width: isSelected
                    ? 5
                    : (isProviderHasValue(title) ? 5 : 0), // Adjust width
                height: isSelected
                    ? 27
                    : (isProviderHasValue(title) ? 10 : 0), // Adjust height
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.brandSecondary500
                      : (isProviderHasValue(title)
                          ? AppColors.brandSecondary500
                          : Colors.transparent), // Adjust color
                  borderRadius: BorderRadius.circular(
                    isSelected || isProviderHasValue(title)
                        ? 20
                        : 10, // Border radius
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            // Wrap the Text widget with Expanded
            Expanded(
              child: Text(
                title,
                overflow:
                    TextOverflow.visible, // Allow text to wrap to the next line
                maxLines: 2,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'DM Sans',
                  color: isSelected ? AppColors.brandNeutral900 : Colors.grey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool isProviderHasValue(String title) {
    switch (title) {
      case 'Initiated by':
        return ref.read(initiatedByTextProvider).isNotEmpty;
      case 'Initiation date':
        return (ref.read(initiationFromDateTextProvider) !=
                AppLocalizations.of(context)?.select_date ||
            ref.read(initiationToDateTextProvider) !=
                AppLocalizations.of(context)?.select_date);
      case 'Expiry date':
        return (ref.read(expiryFromDateTextProvider) !=
                AppLocalizations.of(context)?.select_date ||
            ref.read(expiryToDateTextProvider) !=
                AppLocalizations.of(context)?.select_date);
      case 'Completed date':
        return (ref.read(completedFromDateTextProvider) !=
                AppLocalizations.of(context)?.select_date ||
            ref.read(completedToDateTextProvider) !=
                AppLocalizations.of(context)?.select_date);
      case 'Declined date':
        return (ref.read(declinedFromDateTextProvider) !=
                AppLocalizations.of(context)?.select_date ||
            ref.read(declinedToDateTextProvider) !=
                AppLocalizations.of(context)?.select_date);
      case 'Templates':
        return ref.read(templatesTextProvider).isNotEmpty;
      case 'Declined by':
        return ref.read(declinedByTextProvider).isNotEmpty;
      case 'Reclled date':
        return (ref.read(recalledFromDateTextProvider) !=
                AppLocalizations.of(context)?.select_date ||
            ref.read(recalledToDateTextProvider) !=
                AppLocalizations.of(context)?.select_date);
      case 'Recalled by':
        return ref.read(recalledByTextProvider).isNotEmpty;
      case 'Inactived date':
        return (ref.read(inactiveFromDateTextProvider) !=
                AppLocalizations.of(context)?.select_date ||
            ref.read(inactiveToDateTextProvider) !=
                AppLocalizations.of(context)?.select_date);
      case 'Inactived by':
        return ref.read(inactivatedByTextProvider).isNotEmpty;
      case 'Last signed/reviewed by':
        return ref.read(lastSignedByTextProvider).isNotEmpty;
      case 'Status':
        return ref.read(statusTextProvider).isNotEmpty;
      default:
        return false; // No value for unknown titles
    }
  }

  // Example for adding common filters. This can be customized
  List<Widget> buildCommonFilters() {
    final filters = ref.watch(filterProvider); // Get the selected filter name
    return [
      buildFilterOption(
        AppLocalizations.of(context)?.initiated_on ?? "Initiation date",
        filters[AppLocalizations.of(context)?.initiated_on]!,
      ),
      buildFilterOption(
        AppLocalizations.of(context)?.initiated_by ?? "Initiated by",
        filters[AppLocalizations.of(context)?.initiated_by]!,
      ),
      buildFilterOption(
        AppLocalizations.of(context)?.expiry_date ?? "Expiry date",
        filters[AppLocalizations.of(context)?.expiry_date]!,
      ),
      buildFilterOption(
        AppLocalizations.of(context)?.templates ?? "Templates",
        filters[AppLocalizations.of(context)?.templates]!,
      ),
    ];
  }
}
