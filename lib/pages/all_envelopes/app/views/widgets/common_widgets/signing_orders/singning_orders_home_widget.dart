import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/signing_order_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/signing_orders/signing_order_recalled_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/signing_orders/signing_orders_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SigningOrdersHomeWidget extends ConsumerWidget{
  String? remarks;
  String? date;
  String? declinedDate;
  SigningOrdersHomeWidget({super.key, this.remarks = '', this.date = '', this.declinedDate = ''});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
  final state =  ref.watch(signingOrderPageProvider);
  final viewmodel = ref.read(signingOrderPageProvider.notifier);
  final authstate = ref.watch(authProvider.notifier);
  int noOfparticipants = state.listOfSignatorires!.length;
    return 
     Container(
      constraints: BoxConstraints(
    maxHeight:  MediaQuery.of(context).size.height * 0.74, // Maximum height limit
  ),
     
      padding: const EdgeInsets.only(bottom: 12,top: 12,left: 17,right: 16),
      child:  state.isLoading?const BackdropLoader():
       Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          H3Medium(text: AppLocalizations.of(context)!.signing_order ?? 'Signing Order',),
          const SizedBox(height:2),
          Text.rich(
            TextSpan(
              text: AppLocalizations.of(context)!.workflow_type ?? 'Workflow type' ': ',
              style:  TextStyles.b3Medium( ).copyWith(color: AppColors.brandNeutral600),
              children: [
                TextSpan(
                  text:state.workflowType,
                  style:TextStyles.b3Bold( ).copyWith(color: AppColors.brandNeutral600),
                )
              ]

            )
            
          ),
        const SizedBox(height:2),
        B3Bold(text:  '${AppLocalizations.of(context)!.no_of_participants}  $noOfparticipants'),

          // const SizedBox(height: 16,),
          // B2Bold(text: 'Initiator Details' ),
          
         if(state.recalledSignatories!=[])
          Column(
            children:state.recalledSignatories!.map((e)=>Padding(padding:const  EdgeInsets.only(bottom: 10),
            child:
            SigningOrderRecalledWidget(initiatorEntity: state.initiatorDetailsEntity, name: authstate.currentUser!.name ??'Unknown',emailId: authstate.currentUser!.email??'',date: viewmodel.getRecalledDate(date??''), remarks: remarks ??''))

            ).toList()
          ),
          Expanded(child: SigningOrdersPage(initiatorEntity: state.initiatorDetailsEntity, otherSignatories:state.otherSignatories??[],recalledSignatories: state.recalledSignatories??[],workflowType: state.workflowType??'', declinedDate: declinedDate)),
        ],
      ),

    ) 
   ;
}
}