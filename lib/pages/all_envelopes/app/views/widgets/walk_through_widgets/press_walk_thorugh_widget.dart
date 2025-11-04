import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';

import '../../../../../../commons/components/text/app/views/custom_text_library.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../../../../commons/utils/open_custom_bottom_sheet.dart';
import '../common_widgets/card_list_tile.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class PressWalkThorughWidget extends ConsumerWidget{

  final GlobalKey? longpresselementKey;
  final bool? hasWhiteBorder;
  final EnvelopeDataEntity documents;

  const PressWalkThorughWidget({
      super.key,
      required this.longpresselementKey,
      this.hasWhiteBorder= true,
      required this.documents,
  });

@override
  Widget build(BuildContext context, WidgetRef ref) {
    
    return Container(
      margin: const EdgeInsetsDirectional.all(8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: hasWhiteBorder! ? AppColors.brandNeutral100 : Colors.transparent,
      ),
      child: GestureDetector(
        onTap: () async {
          openCustomBottomSheet(
              context: context,
              child: CardListTile(entity: documents, status: AppLocalizations.of(context)!.pending_c ?? 'Pending'));
        },
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsetsDirectional.all(4),
              child: SvgPicture.asset(AppIcons.envelopeIcon,
                  width: 20, height: 20, alignment: Alignment.topLeft),
            ),
            const SizedBox(
              width: 20,
              height: 20,
            ),
            Expanded(
                child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                B3Medium(
                  text: documents.displayName!,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                const SizedBox(
                  height: 4,
                ),
                B5Medium(
                    text:
                        '${AppLocalizations.of(context)!.by} ${documents.name} ${AppLocalizations.of(context)!.on} ${formatDate(documents.uploadTime!)}'),
                if (documents.noOfAttachment != 0)
                  Row(
                    children: [
                      if (documents.noOfAttachment != 0)
                        SvgPicture.asset(AppIcons.attachmentIcon,
                            width: 12,
                            height: 12,
                            color: AppColors.brandNeutral500),
                      B5Medium(
                          text:
                              ' ${documents.noOfAttachment} ${AppLocalizations.of(context)!.documents_attached}',
                          color: AppColors.brandNeutral500),
                    ],
                  ),
              ],
            )),
            SvgPicture.asset(AppIcons.moreIcon),
          ],
        ),
      ),
    );
  }
  formatDate(String inputDate) {
    try {
      DateTime parsedDate = DateFormat('dd/MM/yyyy HH:mm:ss').parse(inputDate);
      String formattedDate =
          '${DateFormat('MMM d').format(parsedDate)} ${DateFormat('yyyy').format(parsedDate)}';
      return formattedDate;
    } catch (e) {
      return '';
    }
  }

}