import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:flutter/material.dart';

import '../../../../../../commons/constants/app_colors.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class RemarksBox extends StatelessWidget {
  final String remarks;
  final String status;

  const RemarksBox({required this.remarks, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsetsDirectional.all(16.0),
      margin: const EdgeInsetsDirectional.all(16.0),
      decoration: ShapeDecoration(
        color: status == AppLocalizations.of(context)!.declined ?AppColors.stateRed50: AppColors.brandPrimary50,
        shape: DashedBorder(
          color: status == AppLocalizations.of(context)!.declined ?AppColors.stateRed700 : AppColors.brandPrimary700,
          dashWidth: 4,
          dashSpace: 4,
          strokeWidth: 1,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B3Bold(
            text: AppLocalizations.of(context)?.remarks ?? 'Remarks',
            color: AppColors.brandNeutral900,
          ),
          const SizedBox(height: 8.0),
          B3Medium(
            text: remarks,
            color: AppColors.brandNeutral700,
          ),
        ],
      ),
    );
  }
}
