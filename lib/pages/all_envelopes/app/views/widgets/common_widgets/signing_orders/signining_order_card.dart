import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/signing_order_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signatories_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../domain/entities/signing_order_entities/initiator_entity.dart';

class SigniningOrderCard extends ConsumerWidget {
   final SignatoriesEntity signatoriesEntity;
   String? declinedDate;
   final InitiatorEntity? initiatorEntity;
   SigniningOrderCard({super.key,required this.signatoriesEntity, this.declinedDate = '', this.initiatorEntity});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
 

  
  return Container(
      decoration: BoxDecoration(
            color: AppColors.brandNeutral100,
        borderRadius: BorderRadius.circular(8), ),
      child: Column(
        children: [
          
      const SizedBox(height: 20,),
          Container(
            margin:  const EdgeInsets.fromLTRB(10, 8, 12, 8),
            child:  _buildCardContent(ref, context, declinedDate)
          )
        

        ],
      ),
    )
    ;
  }
  
Widget _buildCardContent(WidgetRef ref, BuildContext context, String? declinedDate) {
  final viewmodel = ref.read(signingOrderPageProvider.notifier);

  // Validate data
  String status = signatoriesEntity.status ?? AppLocalizations.of(context)!.unknown;
  int signerType = signatoriesEntity.signerType ?? 0;
  String date = declinedDate == '' ? viewmodel.formatDate(signatoriesEntity.signedDate ?? '', ): viewmodel.getRecalledDate(declinedDate!);
  String delegatedName = '';
  String delegatedEmail = '';

  if (status.contains(AppLocalizations.of(context)!.delegate_keyword) && signatoriesEntity.remarks != null) {
    List<String> delegatedDetails = signatoriesEntity.remarks!.split(' ');
    if (delegatedDetails.length >= 2) {
      delegatedName = delegatedDetails[delegatedDetails.length - 2];
      delegatedEmail = delegatedDetails.last;
    }
  }

  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    text: signatoriesEntity.name ?? AppLocalizations.of(context)!.unknown_name,
                    style: TextStyles.b3Bold()
                        .copyWith(color: AppColors.brandNeutral900),
                    children: [
                      TextSpan(
                        text: signerType == 1 ? AppLocalizations.of(context)!.signer_b : AppLocalizations.of(context)!.reviewer_b,
                        style: TextStyles.b4Medium()
                            .copyWith(color: AppColors.brandNeutral900),
                      ),
                    ],
                  ),
                  softWrap: true,
                  overflow: TextOverflow.ellipsis,
                ),
                B4Medium(text: signatoriesEntity.emailId ?? AppLocalizations.of(context)!.unknown_email),
              ],
            ),
          ),
          const SizedBox(width: 8),
          if (!status.contains(AppLocalizations.of(context)!.delegate_keyword ))
            Container(
              height: 20,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(32),
                color: viewmodel.getColor(status),
              ),
              child: Center(
                child: B4Medium(
                  text: status != AppLocalizations.of(context)!.pending
                      ? viewmodel.getSignerStatus(status, signerType)
                      : viewmodel.getStatus(status, signerType),
                  color: viewmodel.TextgetColor(status),
                ),
              ),
            ),
        ],
      ),
      if (status != AppLocalizations.of(context)!.pending_c &&
          status != AppLocalizations.of(context)!.not_yet_started &&
          status != AppLocalizations.of(context)!.delegate_pending)
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            B4Regular(
              text: '$status ${AppLocalizations.of(context)!.on} $date',
              color: AppColors.brandNeutral600,
            ),
          ],
        ),
    ],
  );
}


 
 
}