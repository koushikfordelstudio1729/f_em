import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FilterNotifier extends StateNotifier<Map<String, bool>> {
  FilterNotifier()
      : super({
          "Initiation date": true, // First filter selected by default
          "Initiated by": false,
          "Expiry date": false,
          "Templates": false,
          "Completed date": false,
          "Status": false,
          "Inactived date": false,
          "Inactived by": false,
          "Declined date": false,
          "Declined by": false,
          "Recalled date": false,
          "Recalled by": false,
          "Last signed/reviewed by": false,
        });

  void updateFilter(String key, String status, BuildContext context) {
    // If the key is not found, use the initial value based on the status
    if (!state.containsKey(key)) {
      key = _getFilterForStatus(status, context);
    }

    state = {
      for (var entry in state.entries)
        entry.key:
            entry.key == key, // Set the selected key to true, others to false
    };
  }

  // Toggle filter selection: Only one filter can be selected at a time
  void toggleFilter(String filter) {
    state = state.map((key, value) => MapEntry(key, key == filter));
  }

  void setFilterBasedOnStatus(String status, BuildContext context) {
    // Reset all filters to false, then set the corresponding filter to true based on the status
    state = {
      for (var entry in state.entries)
        entry.key:
            entry.key == _getFilterForStatus(status, context) ? true : false
    };
  }

  String _getFilterForStatus(String status, BuildContext context) {
    switch (status) {
      case 'All envelopes':
        return AppLocalizations.of(context)!.initiated_on ?? "Initiation date";
      case 'Completed':
        return AppLocalizations.of(context)!.completed_on ?? "Completed date";
      case 'Expired':
        return AppLocalizations.of(context)!.expiry_date ?? "Expiry date";
      case 'Declined':
        return AppLocalizations.of(context)!.declined_on ?? "Declined date";
      case 'Inactive':
        return AppLocalizations.of(context)!.inactived_on ?? "Inactived date";
      case 'Recalled':
        return AppLocalizations.of(context)!.recalled_on ?? "Recalled date";
      case 'Need your signature':
      case 'Waiting for others':
        return AppLocalizations.of(context)!.last_signed_reviewed_by ??
            "Last signed/reviewed by";
      // Add more cases for other statuses as needed
      default:
        return AppLocalizations.of(context)!.initiated_on ??
            "Initiation date"; // Default to a valid filter
    }
  }

  // void resetFiltersState(bool isReset) {
  //   state = {
  //     "Initiation date": isReset,
  //     "Initiated by": isReset,
  //     "Expiry date": isReset,
  //     "Templates": isReset,
  //     "Completed date": isReset,
  //     "Status": isReset,
  //     "Inactive date": isReset,
  //     "Inactivated by": isReset,
  //     "Declined date": isReset,
  //     "Declined by": isReset,
  //     "Recalled date": isReset,
  //     "Recalled by": isReset,
  //   };
  // }
}
