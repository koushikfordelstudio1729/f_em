import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../commons/constants/app_colors.dart';
import '../../../providers/envelope_count_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Please Fix the file name to selected_year_bottom_sheet.dart

class SelectedYearBottomSheet extends ConsumerStatefulWidget {
  final String selectedYear;
  final ValueChanged<String> onYearSelected;
  final bool isFromDocLog;
  const SelectedYearBottomSheet( {
    super.key,
    required this.selectedYear,
    required this.onYearSelected,
    this.isFromDocLog = false
  });
  @override
  _SelectedYearBottomSheetState createState() =>
      _SelectedYearBottomSheetState();
}

class _SelectedYearBottomSheetState
    extends ConsumerState<SelectedYearBottomSheet> {

    late ScrollController _scrollController;
  
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    // Schedule scroll after build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToSelectedYear();
    });
  }
    @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
  void _scrollToSelectedYear() {
    final selectedYearState = ref.read(selectedYearProvider);
    final currentYear = DateTime.now().year;
    
    if (selectedYearState != null) {
      final selectedYearInt = int.parse(selectedYearState);
      final index = currentYear - selectedYearInt;
      final itemHeight = 56.0; 
      final offset = index * itemHeight;
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          offset,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
        );
      }
    }
  }
  List<String> generateYearRanges() {
      final currentYear = DateTime.now().year;
      const int startYear = 2020;
      List<String> yearRanges = [];

      // Generate years from current year down to 2020 in descending order
      for (int year = startYear; year <= currentYear; year++) {
        yearRanges.add(year.toString());
      }
      return yearRanges;
    }
  @override
  Widget build(BuildContext context) {
    final selectedYearState =widget.isFromDocLog?ref.watch(docLogselectedYearProvider):ref.watch(selectedYearProvider);
    final summaryState = ref.read(envelopePageProvider.notifier);
    final years = generateYearRanges();
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        width: double.infinity,
        height: 258,
        padding: const EdgeInsetsDirectional.all(16),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.only(bottom: 16),
              child: H2Bold(text: AppLocalizations.of(context)?.select_year ?? 'Select year'),
            ),
            Expanded(
              child: ListView.builder(
                  itemCount: years.length,
                  itemBuilder: (context, index) {
                    final item = years[index];
                    final isSelected = item == selectedYearState;
                    return  Padding(
                        padding:
                            const EdgeInsetsDirectional.symmetric(vertical: 8, horizontal: 36),
                        child: Container(
                          padding: const EdgeInsetsDirectional.symmetric(
                              vertical: 12),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.brandNeutral100
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          child: 
                          GestureDetector(
                      onTap: () {
                        if(widget.isFromDocLog){
                           ref.read(docLogselectedYearProvider.notifier).state =item;
                        }
                        else{

                        ref.read(selectedYearProvider.notifier).state = item;}
                        widget.onYearSelected(item);
                      },
                      child:
                          Center(
                            child: isSelected
                                ? B2Bold(
                                    text: item,
                                    color: AppColors.brandNeutral900,
                                  )
                                : B2Medium(
                                    text: item,
                                    color: AppColors.brandNeutral400,
                                  ),
                          ),
                        ),
                      ),
                    );
                  }),
            ),
            const SizedBox(height: 8),
            SizedBox(
            width: double.maxFinite,
            child:  SolidButtonWidget(
                  label: AppLocalizations.of(context)?.apply ?? 'Apply',
                  onPressed: () {
                    if(widget.isFromDocLog)
                    {
                         ref.read(docLogheaderUpdateProvider.notifier).state =
                        selectedYearState;
                        
                    }
                    else{
                    ref.read(mainheaderUpdateProvider.notifier).state =
                        selectedYearState;
                    summaryState
                        .getSummaryNeedYourSignatureCount(selectedYearState!);
                    }

                    // ref.read(selectedYearProvider.notifier).state = selectedYearState;
                    Navigator.of(context).pop();
                  }),
            ),
          ],
        ),
      ),
    );
  }
}
