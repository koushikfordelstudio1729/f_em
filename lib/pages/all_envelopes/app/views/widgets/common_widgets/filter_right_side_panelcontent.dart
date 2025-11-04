import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_count_provider.dart';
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
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_templatecontent.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FilterRightSidePanel extends ConsumerStatefulWidget {
  const FilterRightSidePanel({
    Key? key,
  }) : super(key: key);

  @override
  _FilterPanelState createState() => _FilterPanelState();
}

class _FilterPanelState extends ConsumerState<FilterRightSidePanel> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final count = ref.watch(countProvider);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4.0),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ClearDataUtility.clearFilterData(ref);
              // Clear All action
            },
            child: Text(
              AppLocalizations.of(context)?.clear_all ?? 'Clear all',
              style: TextStyle(color: AppColors.brandPrimary600),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              _applyFilterAction();
              if (count == 0) {
                ref.read(countProvider.notifier).increment();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.brandPrimary600,
              minimumSize: const Size(150, 40),
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(5), // Sets border radius to 5
              ),
            ),
            child: Text(
              AppLocalizations.of(context)!.apply ?? "Apply",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  void _applyFilterAction() {
    final status = ref.watch(statusProvider);
    // Use a listener to change the state outside of the build method
    final filters = ref.watch(filterProvider);
    final selectedFilter = filters.entries
        .firstWhere((entry) => entry.value)
        .key; // Get the selected filter name

    if (status == AppLocalizations.of(context)!.all_envelopes) {
      Navigator.pop(context);
      final viewModel = ref.read(allEnvelopesListProvider.notifier);

      // Reset page number and clear the list for every new filter action
      viewModel.resetPageNumber(1);
      viewModel.clearList();

      // Define actions for each filter
      final filterActions = {
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date": () {
          final startDate = ref.watch(initiationFromDateTextProvider);
          final endDate = ref.watch(initiationToDateTextProvider);
          viewModel.updateFilter(newStartDate: startDate, newEndDate: endDate);
        },
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by": () {
          final docOwner = ref.read(initiatedByTextProvider);
          viewModel.updateFilter(newDocOwner: docOwner);
        },
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date": () {
          final expiryStartDate = ref.watch(expiryFromDateTextProvider);
          final expiryEndDate = ref.watch(expiryToDateTextProvider);
          viewModel.updateFilter(
              newExpiryStartDate: expiryStartDate,
              newExpiryEndDate: expiryEndDate);
          // No specific action for "Expiry date" in this example
        },
        AppLocalizations.of(context)!.templates ?? "Templates": () {
          final templates = ref.read(templatesTextProvider);
          viewModel.updateFilter(newCategoryName: templates);
        }
      };

      // Loop through all selected filters and apply their actions
      final selectedFilters = [
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date",
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by",
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date",
        AppLocalizations.of(context)!.templates ?? "Templates"
      ]; // Replace with the actual list of user-selected filters

      for (var filter in selectedFilters) {
        if (filterActions.containsKey(filter)) {
          filterActions[filter]?.call();
        }
      }
      // Fetch updated data
      viewModel.getAllEnvelopesList();
    } else if (status == AppLocalizations.of(context)!.completed) {
      Navigator.pop(context);
      final viewModel = ref.read(completedListProvider.notifier);

      // Reset page number and clear the list for every new filter action
      viewModel.resetPageNumber(1);
      viewModel.clearList();

      // Define actions for each filter
      final filterActions = {
        AppLocalizations.of(context)!.completed_on ?? "Completed date": () {
          final completedStartDate = ref.watch(completedFromDateTextProvider);
          final completedEndDate = ref.watch(completedToDateTextProvider);
          viewModel.updateFilter(
              newCompletedStartDate: completedStartDate,
              newCompletedEndDate: completedEndDate);
        },
        AppLocalizations.of(context)!.status ?? "Status": () {
          // No specific action for "Status" in this example
        },
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date": () {
          final startDate = ref.watch(initiationFromDateTextProvider);
          final endDate = ref.watch(initiationToDateTextProvider);
          viewModel.updateFilter(newStartDate: startDate, newEndDate: endDate);
        },
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by": () {
          final docOwner = ref.read(initiatedByTextProvider);
          viewModel.updateFilter(newDocOwner: docOwner);
        },
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date": () {
          final expiryStartDate = ref.watch(expiryFromDateTextProvider);
          final expiryEndDate = ref.watch(expiryToDateTextProvider);
          viewModel.updateFilter(
              newExpiryStartDate: expiryStartDate,
              newExpiryEndDate: expiryEndDate);
        },
        AppLocalizations.of(context)!.templates ?? "Templates": () {
          final templates = ref.read(templatesTextProvider);
          viewModel.updateFilter(newCategoryName: templates);
        }
      };

      // Loop through all selected filters and apply their actions
      final selectedFilters = [
        AppLocalizations.of(context)!.completed_on ?? "Completed date",
        AppLocalizations.of(context)!.status ?? "Status",
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date",
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by",
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date",
        AppLocalizations.of(context)!.templates ?? "Templates"
      ]; // Replace with the actual list of user-selected filters

      for (var filter in selectedFilters) {
        if (filterActions.containsKey(filter)) {
          filterActions[filter]?.call();
        }
      }
      // Fetch updated data
      viewModel.getNeedYourSignatureList(ref.read(mainheaderUpdateProvider)!);
    } else if (status == AppLocalizations.of(context)!.declined) {
      Navigator.pop(context);
      final viewModel = ref.read(declinedListProvider.notifier);

      // Reset page number and clear the list for every new filter action
      viewModel.resetPageNumber(1);
      viewModel.clearList();

      // Define actions for each filter
      final filterActions = {
        AppLocalizations.of(context)!.declined_on ?? "Declined Date": () {
          final declinedStartDate = ref.watch(declinedFromDateTextProvider);
          final declinedEndDate = ref.watch(declinedToDateTextProvider);
          viewModel.updateFilter(
              newDeclinedDate: declinedStartDate,
              newDeclinedEndDate: declinedEndDate);
        },
        AppLocalizations.of(context)!.declined_by ?? "Declined by": () {
          final declinedBy = ref.read(declinedByTextProvider);
          viewModel.updateFilter(newDeclinedBy: declinedBy);
        },
        AppLocalizations.of(context)!.status ?? "Status": () {
          // No specific action for "Status" in this example
        },
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date": () {
          final startDate = ref.watch(initiationFromDateTextProvider);
          final endDate = ref.watch(initiationToDateTextProvider);
          viewModel.updateFilter(newStartDate: startDate, newEndDate: endDate);
        },
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by": () {
          final docOwner = ref.read(initiatedByTextProvider);
          viewModel.updateFilter(newDocOwner: docOwner);
        },
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date": () {
          final expiryStartDate = ref.watch(expiryFromDateTextProvider);
          final expiryEndDate = ref.watch(expiryToDateTextProvider);
          viewModel.updateFilter(
              newExpiryStartDate: expiryStartDate,
              newExpiryEndDate: expiryEndDate);
        },
        AppLocalizations.of(context)!.templates ?? "Templates": () {
          final templates = ref.read(templatesTextProvider);
          viewModel.updateFilter(newCategoryName: templates);
        }
      };

      // Loop through all selected filters and apply their actions
      final selectedFilters = [
        AppLocalizations.of(context)!.declined_on ?? "Declined date",
        AppLocalizations.of(context)!.declined_by ?? "Declined by",
        AppLocalizations.of(context)!.status ?? "Status",
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date",
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by",
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date",
        AppLocalizations.of(context)!.templates ?? "Templates"
      ]; // Replace with the actual list of user-selected filters

      for (var filter in selectedFilters) {
        if (filterActions.containsKey(filter)) {
          filterActions[filter]?.call();
        }
      }
      // Fetch updated data
      viewModel.getDeclinedList(ref.read(mainheaderUpdateProvider)!);

      // if (selectedFilter == "Declined Date") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(declinedListProvider.notifier);
      //   viewModel.updateFilter(newDeclinedDate: "startDate");
      //   ref.read(declinedListProvider.notifier).clearList();
      //   viewModel.resetPageNumber(1);
      //   ref
      //       .watch(declinedListProvider.notifier)
      //       .getDeclinedList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Declined by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(declinedListProvider.notifier);
      //   final declinedBy = ref.read(declinedByTextProvider);
      //   viewModel.updateFilter(newDeclinedBy: declinedBy);
      //   viewModel.resetPageNumber(1);
      //   ref.read(declinedListProvider.notifier).clearList();
      //   ref
      //       .watch(declinedListProvider.notifier)
      //       .getDeclinedList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Status") {
      //   Navigator.pop(context);
      // } else if (selectedFilter == "Initiation date") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(declinedListProvider.notifier);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(
      //       newStartDate: ref.watch(initiationFromDateTextProvider));
      //   ref.read(declinedListProvider.notifier).clearList();
      //   ref
      //       .watch(declinedListProvider.notifier)
      //       .getDeclinedList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Initiated by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(declinedListProvider.notifier);
      //   final docOwner = ref.read(initiatedByTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newDocOwner: docOwner);
      //   ref.read(declinedListProvider.notifier).clearList();
      //   ref
      //       .watch(declinedListProvider.notifier)
      //       .getDeclinedList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Expiry date") {
      //   Navigator.pop(context);
      // } else if (selectedFilter == "Templates") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(declinedListProvider.notifier);
      //   final templates = ref.read(templatesTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newCategoryName: templates);
      //   ref.read(declinedListProvider.notifier).clearList();
      //   ref
      //       .watch(declinedListProvider.notifier)
      //       .getDeclinedList(ref.read(mainheaderUpdateProvider)!);
      // }
    } else if (status == AppLocalizations.of(context)!.recalled) {
      Navigator.pop(context);
      final viewModel = ref.read(recalledListProvider.notifier);

      // Reset page number and clear the list for every new filter action
      viewModel.resetPageNumber(1);
      viewModel.clearList();

      // Define actions for each filter
      final filterActions = {
        AppLocalizations.of(context)!.recalled_on ?? "Recalled date": () {
          final recalledStartDate = ref.watch(recalledFromDateTextProvider);
          final recalledEndDate = ref.watch(recalledToDateTextProvider);
          viewModel.updateFilter(
              newRecalledDate: recalledStartDate,
              newRecalledEndDate: recalledEndDate);
        },
        AppLocalizations.of(context)!.recalled_by ?? "Recalled by": () {
          final recalledBy = ref.read(recalledByTextProvider);
          viewModel.updateFilter(newDocOwner: recalledBy);
        },
        AppLocalizations.of(context)!.status ?? "Status": () {
          // No specific action for "Status" in this example
        },
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date": () {
          final startDate = ref.watch(initiationFromDateTextProvider);
          final endDate = ref.watch(initiationToDateTextProvider);
          viewModel.updateFilter(newStartDate: startDate, newEndDate: endDate);
        },
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by": () {
          final docOwner = ref.read(initiatedByTextProvider);
          viewModel.updateFilter(newDocOwner: docOwner);
        },
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date": () {
          final expiryStartDate = ref.watch(expiryFromDateTextProvider);
          final expiryEndDate = ref.watch(expiryToDateTextProvider);
          viewModel.updateFilter(
              newExpiryStartDate: expiryStartDate,
              newExpiryEndDate: expiryEndDate);
        },
        AppLocalizations.of(context)!.templates ?? "Templates": () {
          final templates = ref.read(templatesTextProvider);
          viewModel.updateFilter(newCategoryName: templates);
        }
      };

      // Loop through all selected filters and apply their actions
      final selectedFilters = [
        AppLocalizations.of(context)!.recalled_by ?? "Recalled by",
        AppLocalizations.of(context)!.recalled_on ?? "Recalled date",
        AppLocalizations.of(context)!.status ?? "Status",
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date",
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by",
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date",
        AppLocalizations.of(context)!.templates ?? "Templates"
      ]; // Replace with the actual list of user-selected filters

      for (var filter in selectedFilters) {
        if (filterActions.containsKey(filter)) {
          filterActions[filter]?.call();
        }
      }
      // Fetch updated data
      viewModel.getRecalledList(ref.read(mainheaderUpdateProvider)!);

      // if (selectedFilter == "Recalled date") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(recalledListProvider.notifier);
      //   viewModel.updateFilter(
      //       newRecalledDate: ref.watch(recalledFromDateTextProvider));
      //   ref.read(recalledListProvider.notifier).clearList();
      //   viewModel.resetPageNumber(1);
      //   ref
      //       .watch(recalledListProvider.notifier)
      //       .getRecalledList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Recalled by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(recalledListProvider.notifier);
      //   final recalledBy = ref.read(recalledByTextProvider);
      //   viewModel.updateFilter(newDocOwner: recalledBy);
      //   viewModel.resetPageNumber(1);
      //   ref.read(recalledListProvider.notifier).clearList();
      //   ref
      //       .watch(recalledListProvider.notifier)
      //       .getRecalledList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Status") {
      //   Navigator.pop(context);
      // } else if (selectedFilter == "Initiation date") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(recalledListProvider.notifier);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(
      //       newStartDate: ref.watch(initiationFromDateTextProvider));
      //   ref.read(recalledListProvider.notifier).clearList();
      //   ref
      //       .watch(recalledListProvider.notifier)
      //       .getRecalledList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Initiated by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(recalledListProvider.notifier);
      //   final docOwner = ref.read(initiatedByTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newDocOwner: docOwner);
      //   ref.read(recalledListProvider.notifier).clearList();
      //   ref
      //       .watch(recalledListProvider.notifier)
      //       .getRecalledList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Expiry date") {
      //   Navigator.pop(context);
      // } else if (selectedFilter == "Templates") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(recalledListProvider.notifier);
      //   final templates = ref.read(templatesTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newCategoryName: templates);
      //   ref.read(recalledListProvider.notifier).clearList();
      //   ref
      //       .watch(recalledListProvider.notifier)
      //       .getRecalledList(ref.read(mainheaderUpdateProvider)!);
      // }
    } else if (status == AppLocalizations.of(context)!.inactive) {
      Navigator.pop(context);
      final viewModel = ref.read(inactiveListProvider.notifier);

      // Reset page number and clear the list for every new filter action
      viewModel.resetPageNumber(1);
      viewModel.clearList();

      // Define actions for each filter
      final filterActions = {
        AppLocalizations.of(context)!.inactived_on ?? "Inactived date": () {
          final inactiveStartDate = ref.watch(inactiveFromDateTextProvider);
          final inactiveEndDate = ref.watch(inactiveToDateTextProvider);
          viewModel.updateFilter(
              newInactiveDate: inactiveStartDate,
              newInactiveEndDate: inactiveEndDate);
        },
        AppLocalizations.of(context)!.inactived_by ?? "Inactived by": () {
          final inactivatedBy = ref.read(inactivatedByTextProvider);
          viewModel.updateFilter(newDocOwner: inactivatedBy);
        },
        AppLocalizations.of(context)!.status ?? "Status": () {
          // No specific action for "Status" in this example
        },
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date": () {
          final startDate = ref.watch(initiationFromDateTextProvider);
          final endDate = ref.watch(initiationToDateTextProvider);
          viewModel.updateFilter(newStartDate: startDate, newEndDate: endDate);
        },
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by": () {
          final docOwner = ref.read(initiatedByTextProvider);
          viewModel.updateFilter(newDocOwner: docOwner);
        },
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date": () {
          final expiryStartDate = ref.watch(expiryFromDateTextProvider);
          final expiryEndDate = ref.watch(expiryToDateTextProvider);
          viewModel.updateFilter(
              newExpiryStartDate: expiryStartDate,
              newExpiryEndDate: expiryEndDate);
        },
        AppLocalizations.of(context)!.templates ?? "Templates": () {
          final templates = ref.read(templatesTextProvider);
          viewModel.updateFilter(newCategoryName: templates);
        }
      };

      // Loop through all selected filters and apply their actions
      final selectedFilters = [
        AppLocalizations.of(context)!.inactived_on ?? "Inactived date",
        AppLocalizations.of(context)!.inactived_by ?? "Inactived by",
        AppLocalizations.of(context)!.status ?? "Status",
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date",
        AppLocalizations.of(context)!.initiated_on ?? "Initiated by",
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date",
        AppLocalizations.of(context)!.templates ?? "Templates"
      ]; // Replace with the actual list of user-selected filters

      for (var filter in selectedFilters) {
        if (filterActions.containsKey(filter)) {
          filterActions[filter]?.call();
        }
      }
      // Fetch updated data
      viewModel.getInactiveList(ref.read(mainheaderUpdateProvider)!);

      // if (selectedFilter == "Inactive date") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(inactiveListProvider.notifier);
      //   viewModel.updateFilter(
      //       newInactiveDate: ref.watch(inactiveFromDateTextProvider));
      //   ref.read(inactiveListProvider.notifier).clearList();
      //   ref
      //       .watch(inactiveListProvider.notifier)
      //       .getInactiveList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Inactivated by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(inactiveListProvider.notifier);
      //   final inactivatedBy = ref.read(inactivatedByTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newDocOwner: inactivatedBy);
      //   ref.read(inactiveListProvider.notifier).clearList();
      //   ref
      //       .watch(inactiveListProvider.notifier)
      //       .getInactiveList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Status") {
      //   Navigator.pop(context);
      // } else if (selectedFilter == "Initiation date") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(inactiveListProvider.notifier);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(
      //       newStartDate: ref.watch(initiationFromDateTextProvider));
      //   ref.read(inactiveListProvider.notifier).clearList();
      //   ref
      //       .watch(inactiveListProvider.notifier)
      //       .getInactiveList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Initiated by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(inactiveListProvider.notifier);
      //   final docOwner = ref.read(initiatedByTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newDocOwner: docOwner);
      //   ref.read(inactiveListProvider.notifier).clearList();
      //   ref
      //       .watch(inactiveListProvider.notifier)
      //       .getInactiveList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Expiry date") {
      //   Navigator.pop(context);
      // } else if (selectedFilter == "Templates") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(inactiveListProvider.notifier);
      //   final templates = ref.read(templatesTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newCategoryName: templates);
      //   ref.read(inactiveListProvider.notifier).clearList();
      //   ref
      //       .watch(inactiveListProvider.notifier)
      //       .getInactiveList(ref.read(mainheaderUpdateProvider)!);
      // }
    } else if (status == AppLocalizations.of(context)!.need_your_signature) {
      Navigator.pop(context);
      final viewModel = ref.read(needYourSignatureListProvider.notifier);

      // Reset page number and clear the list for every new filter action
      viewModel.resetPageNumber(1);
      viewModel.clearList();

      // Define actions for each filter
      final filterActions = {
        AppLocalizations.of(context)!.last_signed_reviewed_by ??
            "Last signed/reviewed by": () {
          final lastSignedBy = ref.read(lastSignedByTextProvider);
          viewModel.updateFilter(newLastSignedBy: lastSignedBy);
        },
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date": () {
          final startDate = ref.watch(initiationFromDateTextProvider);
          final endDate = ref.watch(initiationToDateTextProvider);
          viewModel.updateFilter(newStartDate: startDate, newEndDate: endDate);
        },
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by": () {
          final docOwner = ref.read(initiatedByTextProvider);
          viewModel.updateFilter(newDocOwner: docOwner);
        },
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date": () {
          final expiryStartDate = ref.watch(expiryFromDateTextProvider);
          final expiryEndDate = ref.watch(expiryToDateTextProvider);
          viewModel.updateFilter(
              newExpiryStartDate: expiryStartDate,
              newExpiryEndDate: expiryEndDate);
        },
        AppLocalizations.of(context)!.templates ?? "Templates": () {
          final templates = ref.read(templatesTextProvider);
          viewModel.updateFilter(newCategoryName: templates);
        }
      };

      // Loop through all selected filters and apply their actions
      final selectedFilters = [
        AppLocalizations.of(context)!.last_signed_reviewed_by ??
            "Last signed/reviewed by",
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date",
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by",
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date",
        AppLocalizations.of(context)!.templates ?? "Templates"
      ]; // Replace with the actual list of user-selected filters

      for (var filter in selectedFilters) {
        if (filterActions.containsKey(filter)) {
          filterActions[filter]?.call();
        }
      }
      // Fetch updated data
      viewModel.getNeedYourSignatureList(ref.read(mainheaderUpdateProvider)!);

      // if (selectedFilter == "Last signed/reviewed by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(needYourSignatureListProvider.notifier);
      //   final lastSignedBy = ref.read(lastSignedByTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newLastSignedBy: lastSignedBy);
      //   ref.read(needYourSignatureListProvider.notifier).clearList();
      //   ref
      //       .watch(needYourSignatureListProvider.notifier)
      //       .getNeedYourSignatureList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Initiation date") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(needYourSignatureListProvider.notifier);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(
      //       newStartDate: ref.watch(initiationFromDateTextProvider));
      //   ref.read(needYourSignatureListProvider.notifier).clearList();
      //   ref
      //       .watch(needYourSignatureListProvider.notifier)
      //       .getNeedYourSignatureList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Initiated by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(needYourSignatureListProvider.notifier);
      //   final docOwner = ref.read(initiatedByTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newDocOwner: docOwner);
      //   ref.read(needYourSignatureListProvider.notifier).clearList();
      //   ref
      //       .watch(needYourSignatureListProvider.notifier)
      //       .getNeedYourSignatureList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Expiry date") {
      //   Navigator.pop(context);
      // } else if (selectedFilter == "Templates") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(needYourSignatureListProvider.notifier);
      //   final templates = ref.read(templatesTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newCategoryName: templates);
      //   ref.read(needYourSignatureListProvider.notifier).clearList();
      //   ref
      //       .watch(needYourSignatureListProvider.notifier)
      //       .getNeedYourSignatureList(ref.read(mainheaderUpdateProvider)!);
      // }
    } else if (status == "Waiting for others") {
      Navigator.pop(context);
      final viewModel = ref.read(waitingforOthersListProvider.notifier);

      // Reset page number and clear the list for every new filter action
      viewModel.resetPageNumber(1);
      viewModel.clearList();

      // Define actions for each filter
      final filterActions = {
        AppLocalizations.of(context)!.last_signed_reviewed_by ??
            "Last signed/reviewed by": () {
          final lastSignedBy = ref.read(lastSignedByTextProvider);
          viewModel.updateFilter(newLastSignedBy: lastSignedBy);
        },
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date": () {
          final startDate = ref.watch(initiationFromDateTextProvider);
          final endDate = ref.watch(initiationToDateTextProvider);
          viewModel.updateFilter(newStartDate: startDate, newEndDate: endDate);
        },
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by": () {
          final docOwner = ref.read(initiatedByTextProvider);
          viewModel.updateFilter(newDocOwner: docOwner);
        },
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date": () {
          final expiryStartDate = ref.watch(expiryFromDateTextProvider);
          final expiryEndDate = ref.watch(expiryToDateTextProvider);
          viewModel.updateFilter(
              newExpiryStartDate: expiryStartDate,
              newExpiryEndDate: expiryEndDate);
        },
        AppLocalizations.of(context)!.templates ?? "Templates": () {
          final templates = ref.read(templatesTextProvider);
          viewModel.updateFilter(newCategoryName: templates);
        }
      };

      // Loop through all selected filters and apply their actions
      final selectedFilters = [
        AppLocalizations.of(context)!.last_signed_reviewed_by ??
            "Last signed/reviewed by",
        AppLocalizations.of(context)!.initiated_on ?? "Initiation date",
        AppLocalizations.of(context)!.initiated_by ?? "Initiated by",
        AppLocalizations.of(context)!.expiry_date ?? "Expiry date",
        AppLocalizations.of(context)!.templates ?? "Templates"
      ]; // Replace with the actual list of user-selected filters

      for (var filter in selectedFilters) {
        if (filterActions.containsKey(filter)) {
          filterActions[filter]?.call();
        }
      }
      // Fetch updated data
      viewModel.getWaitingforOthersList(ref.read(mainheaderUpdateProvider)!);

      // if (selectedFilter == "Last signed/reviewed by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(waitingforOthersListProvider.notifier);
      //   final docOwner = ref.read(initiatedByTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newLastSignedBy: docOwner);
      //   ref.read(waitingforOthersListProvider.notifier).clearList();
      //   ref
      //       .watch(waitingforOthersListProvider.notifier)
      //       .getWaitingforOthersList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Initiation date") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(waitingforOthersListProvider.notifier);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(
      //       newStartDate: ref.watch(initiationFromDateTextProvider));
      //   ref.read(waitingforOthersListProvider.notifier).clearList();
      //   ref
      //       .watch(waitingforOthersListProvider.notifier)
      //       .getWaitingforOthersList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Initiated by") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(waitingforOthersListProvider.notifier);
      //   final docOwner = ref.read(initiatedByTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newDocOwner: docOwner);
      //   ref.read(waitingforOthersListProvider.notifier).clearList();
      //   ref
      //       .watch(waitingforOthersListProvider.notifier)
      //       .getWaitingforOthersList(ref.read(mainheaderUpdateProvider)!);
      // } else if (selectedFilter == "Expiry date") {
      //   Navigator.pop(context);
      // } else if (selectedFilter == "Templates") {
      //   Navigator.pop(context);
      //   final viewModel = ref.read(waitingforOthersListProvider.notifier);
      //   final templates = ref.read(templatesTextProvider);
      //   viewModel.resetPageNumber(1);
      //   viewModel.updateFilter(newCategoryName: templates);
      //   ref.read(waitingforOthersListProvider.notifier).clearList();
      //   ref
      //       .watch(waitingforOthersListProvider.notifier)
      //       .getWaitingforOthersList(ref.read(mainheaderUpdateProvider)!);
      // }
    }
  }
}
