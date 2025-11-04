import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/filter_clear_data_utility.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_count_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/main_view/year_selected_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';


class DocLogWidgetHeader extends ConsumerWidget {
 final String documentIdString;

  const DocLogWidgetHeader({super.key,required this.documentIdString});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  

    return Container(
      child: Padding(
        padding: const EdgeInsetsDirectional.all(16.0),
        child: Row(
          children: [
            H3Bold(text: AppLocalizations.of(context)?.document_log ?? 'Document log'),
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
                    text: ref.watch(docLogheaderUpdateProvider)!,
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
                          context, ref.watch(docLogheaderUpdateProvider)!);
                    },
                  )
                ],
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
              isFromDocLog: true,
              selectedYear: selectedyear,
              onYearSelected: (newYear) {
                selectedyear = newYear;
              },
               
              );
        });
  }
}
