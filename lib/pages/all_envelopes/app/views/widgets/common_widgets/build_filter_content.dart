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
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FilterContentPanel extends ConsumerStatefulWidget {
  final String selectedFilter;

  const FilterContentPanel({super.key, required this.selectedFilter});

  @override
  FilterContentPanelState createState() => FilterContentPanelState();
}

class FilterContentPanelState extends ConsumerState<FilterContentPanel> {
  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Map each filter to its corresponding widget-building function
    final filterContentBuilders = {
      AppLocalizations.of(context)!.initiated_on: (_) =>
          const InitiationDateContent(),
      AppLocalizations.of(context)!.initiated_by: (filter) =>
          InitiatedByContent(filter: filter),
      AppLocalizations.of(context)!.expiry_date: (_) =>
          const ExpiryDateContent(),
      AppLocalizations.of(context)!.templates: (_) => const TemplatesContent(),
      AppLocalizations.of(context)!.completed_on: (_) =>
          const CompletedDateContent(),
      AppLocalizations.of(context)!.status: (filter) =>
          StatusContent(filter: filter),
      AppLocalizations.of(context)!.declined_on: (_) =>
          const DeclinedDateContent(),
      AppLocalizations.of(context)!.declined_by: (filter) =>
          DeclinedByContent(filter: filter),
      AppLocalizations.of(context)!.recalled_on: (_) =>
          const RecalledDateContent(),
      AppLocalizations.of(context)!.recalled_by: (filter) =>
          RecalledByContent(filter: filter),
      AppLocalizations.of(context)!.inactived_on: (_) =>
          const InactiveDateContent(),
      AppLocalizations.of(context)!.inactived_by: (filter) =>
          InactivatedByContent(filter: filter),
      AppLocalizations.of(context)!.last_signed_reviewed_by: (filter) =>
          LastSignedByContent(filter: filter)
    };

    // Get the appropriate builder function, or default to a generic container
    //final builder = filterContentBuilders[widget.selectedFilter] ?? (_) => Container();
    final builder = filterContentBuilders[widget.selectedFilter];

    if (builder != null) {
      return builder(
          widget.selectedFilter); // Pass the selected filter as expected
    } else {
      return const SizedBox(); // Return a fallback widget explicitly
    }
  }
}
