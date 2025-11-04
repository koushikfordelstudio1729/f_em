import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/build_filter_content.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_first_panel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_right_side_panelcontent.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class FilterBottomSheet extends ConsumerStatefulWidget {
  const FilterBottomSheet({super.key});

  @override
  _FilterBottomSheetState createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends ConsumerState<FilterBottomSheet> {
  String? selectedDateText; // Placeholder text for TextField

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filters = ref.watch(filterProvider);
    final selectedFilter = filters.entries
        .firstWhere((entry) => entry.value)
        .key; // Get the selected filter name

    return SizedBox(
      height: MediaQuery.of(context).size.height *
          0.6, // Set height for the bottom sheet
      child: Column(
        children: [
          // Title
           Padding(
            padding: const EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                AppLocalizations.of(context)!.filters ?? "Filters",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.brandNeutral900,
                  fontFamily: 'DM Sans'
                ),
              ),
            ),
          ),
          const Divider(
            height: 1,
            color: Colors.grey,
          ), // Divider line

          // Main Content: Two-column layout
          Expanded(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Left Panel: List of filter categories
                const Flexible(
                  flex: 1,
                  child: FilterListPanel(),
                 
                ),

                const VerticalDivider(
                  width: 1,
                  color: Colors.grey,
                ), // Divider between panels

                Flexible(
                  flex: 2,
                  child: Padding(
                    padding:
                        const EdgeInsets.only(left: 5.0, right: 10.0, top: 5.0),
                    child: FilterContentPanel(
                      selectedFilter:
                          selectedFilter, // Pass the selectedFilter here
                    ),
                  ),
                ),
              ],
            ),
          ),

          const FilterRightSidePanel()
        ],
      ),
    );
  }
}
