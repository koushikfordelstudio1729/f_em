import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../../../../commons/utils/open_custom_bottom_sheet.dart';
import '../common_widgets/document_sheet.dart';

class ThreeDotsWalkThroughWidget extends ConsumerWidget {
  final EnvelopeDataEntity documents;
  final bool? hasWhiteBorder;

  const ThreeDotsWalkThroughWidget({
    required this.documents,
    required this.hasWhiteBorder,
    
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      
      alignment: Alignment.topRight,
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius:  const BorderRadius.all(Radius.circular(4.0)),
        color: hasWhiteBorder! ? AppColors.brandNeutral100 : Colors.transparent,
      ),
      child: GestureDetector(
        onTap: () async {
          openCustomBottomSheet(
              context: context,
              child: DocumentActionSheet(
                isInside: false,
                documentName: documents.displayName!,
                workFlowId: documents.workFlowId!,
                isRecallNeeded: false,
                isSigningOrder: true,
                isMarkAsInactive: false,
                isSendRemainder: false,
                isLinkenvelope: false,
                isCertificate: false,
                isvalidationReport: false,
                isComment: true,
                isInitiate: false,
                documentId: documents.documentId!,
                isDownload: true,
                isShare: true,
                isRemarks: false,
                isDelete: false,
                entity: documents,
                status: documents.status!,
                fileData: '',
                isDecline: false,
                isAttachment: false,
              ));
        },
        child: Row(
          
          children: [
            Expanded(child: SizedBox(
      width: 32.0, // Adjust the width
      height: 32.0,
           child: SvgPicture.asset(AppIcons.threeDotsIcon,fit: BoxFit.contain,),),),
            Container(
              padding: const EdgeInsetsDirectional.symmetric(
                  vertical: 4, horizontal: 4),
              decoration: BoxDecoration(
                color: AppColors.brandPrimary50,
                borderRadius: BorderRadius.circular(4),
              ),

              // color: AppColors.brandNeutral800,
            ),
          ],
        ),

        // width: ,
      ),
    );
  }
}
