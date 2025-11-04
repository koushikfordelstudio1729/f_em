import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/app_borders.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SigningOrderRemarksWidget extends StatelessWidget{
  final String remarks;
  const SigningOrderRemarksWidget({super.key,required this.remarks});

  @override
  Widget build(BuildContext context) {
  
  return _buildRemaksCard(remarks, context);
  }
  
Widget _buildRemaksCard(String remarks, BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: ShapeDecoration(
        color: AppColors.brandSecondary50,
        shape: AppBorders.dashedBorder(
          dashWidth: 8.0,
          dashSpace: 6.0,
          strokeWidth: 1.0,
          color: AppColors.brandSecondary300,
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
               B3Bold(text: AppLocalizations.of(context)!.remarks ?? 'Remarks',color: AppColors.brandNeutral900,),
                const SizedBox(height: 4),
                B4Medium(text: remarks,color: AppColors.brandNeutral600,)
              ],
            ),
          ),
        ],
      ),
    );
  }

}