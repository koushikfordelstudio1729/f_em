import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/main_view/year_selected_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/search/app/providers/search_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../providers/envelope_count_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

/// Please Fix the file name to envelope_header_widget.dart

class EnvelopeHeaderWidget extends ConsumerWidget {
  const EnvelopeHeaderWidget({super.key});

  String getCurrentYearInFinancial() {
    int currentYear = DateTime.now().year;
    return '${currentYear}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final searchPageViewmodel = ref.watch(searchPageProvider.notifier);

    return Container(
      decoration: const BoxDecoration(color: Color(0xFFE0EFFF)),
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16.0),
        child: Row(
          children: [
            H3Bold(text: AppLocalizations.of(context)?.envelopes ?? 'Envelopes'),
            const Spacer(),
            Container(
              padding: const EdgeInsetsDirectional.symmetric(
                  vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                  color: const Color(0xFFE0EFFF),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.brandNeutral600)),
              child: Row(
                children: [
                  B3Medium(
                    text: ref.watch(mainheaderUpdateProvider)!,
                  ),
                  const SizedBox(
                    width: 12,
                  ),
                  GestureDetector(
                    child: SvgPicture.asset(
                      AppIcons.downArrowIcon,
                      width: 16,
                      height: 16,
                    ),
                    onTap: () {
                      _showyearSelectionBottomSheet(
                          context, ref.watch(mainheaderUpdateProvider)!);
                    },
                  )
                ],
              ),
            ),
            const SizedBox(
              width: 12,
            ),
            SizedBox(
              width: 32.0,
              height: 32.0,
              child: IconButton(
                style: IconButton.styleFrom(
                  padding: const EdgeInsetsDirectional.all(6.0),
                ),
                icon: SvgPicture.asset(
                  AppIcons.searchIcon,
                  height: 20.0,
                  width: 20.0,
                ),
                onPressed: () async {
                  await searchPageViewmodel.goToEnvelopesSearch(ref, context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showyearSelectionBottomSheet(
      BuildContext context, String selectedyear) {
    /// Use openCustomBottomSheet instead of showModalBottomSheet
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        builder: (context) {
          return SelectedYearBottomSheet(
              selectedYear: selectedyear,
              onYearSelected: (newYear) {
                selectedyear = newYear;
              });
        });
  }
}
