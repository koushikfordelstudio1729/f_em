import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';
import '../../../providers/envelope_list_provider.dart';

class BulkSignWalkThroughWidget extends ConsumerWidget {
  final GlobalKey? buttonKey;
  final bool hasWhiteBorder;
  final List<EnvelopeDataEntity> documents;
  

  const BulkSignWalkThroughWidget({
    super.key,
    this.buttonKey,
    this.hasWhiteBorder = false,
    required this.documents,
    
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(needYourSignatureListProvider);
    return Container(
      key: buttonKey ?? buttonKey,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(4),
        color: hasWhiteBorder ? AppColors.brandNeutral100 : Colors.transparent,
      ),
      child: GestureDetector(
        onTap: (){
          // openCustomBottomSheet(context: context, child: )
        },
        child: Container(
          padding: const EdgeInsets.all(4),
          alignment: Alignment.center,
          decoration: const BoxDecoration(color: Colors.transparent),
          child: SvgPicture.asset(AppIcons.bulkSignIcon, fit: BoxFit.cover, width: 32, height: 32,),
        ),
      ),
    );
  }
}
