import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/subscription_details_widgets/subscription_signature_types_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/expandable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../commons/theming/text_styles.dart';
import '../../../../home_page/app/providers/home_page_provider.dart';

class SubscriptionDetailsWidgets  extends ConsumerWidget
{
  const SubscriptionDetailsWidgets({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
   
   final homePageViewModel = ref.watch(homePageProvider.notifier);
   final state = ref.watch(homePageProvider);
    return  Expanded(child:SingleChildScrollView(
      child:Column(
        children: [
          ListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
        const SizedBox(height: 10,),
        
        _buildAccountTypeWidget(title: 'Plan',imageWidget: AppIcons.noofUsersIcon, isEnvelope: state.user!.profileDetailsEntity!.isEnvelope!),
        const SizedBox(height: 10,),
        
        if(state.user!.profileDetailsEntity!.isEnvelope!)
        _buildEnvelopeWidgets(
          title: 'Envelopes',
          imageWidget: AppIcons.documentIcon,
          envelopesConsume: state.user!.envelopeConsumed!,
          noofEnvelopes: state.user!.noofEnvelopes!,

          ),
        

        _buildWalletWidget(
          title: 'Wallet Info',
          imageWidget: AppImages.walletBadge,
          walletAmmount: state.user!.profileDetailsEntity!.walletAmmount!,
          walletBalance: state.user!.profileDetailsEntity!.walletBalance!,
          // contentWidget: B2Medium(text: '${state.user!.profileDetailsEntity!.walletBalance ?? ''} / ${state.user!.profileDetailsEntity!.walletAmmount}')
        ),

        const SizedBox(height: 10,),
         _buildWidgets(
          imageWidget: AppIcons.quillPenIcon,
          title: 'Signature type',
          contentWidget: const SubscriptionSignatureTypesWidget(),
         ),
          const SizedBox(height: 10,),
          _buildWidgets(
          imageWidget: AppIcons.noofUsersIcon,
          title: 'Users',
          contentWidget: B2Medium(text: state.user!.profileDetailsEntity!.noofUsers ?? '',color: AppColors.brandNeutral900,),
         ), 
            ],
          )
         
        
        ],
    ) ,) )
    ;


  }

  Widget _buildWidgets({required String imageWidget,required Widget contentWidget,required title})
  {
    return Card(
     shadowColor: const Color(0x1B4BB91F),
     shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // rounded corners
          ),
     child: Container(
      height: title == 'Signature type' ? null : 74.0,
        padding: const EdgeInsets.all(12),
        child: Row(  
     
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40,
          width: 40,
         
          decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(100),
               color: AppColors.brandSecondary100,
          ),
          child: Center(child: SvgPicture.asset(imageWidget,width: 24,height: 24,color: AppColors.brandSecondary800,) ,),
        ),
       const SizedBox(width: 12,),
       Expanded( child: 
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Regular(text: title,color: AppColors.brandNeutral900,),
            contentWidget
          ],
        ))
      ],
    )
        ,
      ),
    );
  }
  
  Widget _buildWalletWidget({required String title, required String imageWidget, required int walletAmmount, required int walletBalance}) {
    return Card(
     shadowColor: const Color(0x1B4BB91F),
     shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // rounded corners
          ),
     child: Container(
        padding: const EdgeInsets.all(12),
        child: Row(  
     
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40,
          width: 40,
         
          decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(100),
               color: AppColors.brandSecondary100,
          ),
          child: Center(child: SvgPicture.asset(imageWidget,width: 24,height: 24,color: AppColors.brandSecondary800,) ,),
        ),
       const SizedBox(width: 12,),
       Expanded( child: 
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Regular(text: title,color: AppColors.brandNeutral900,),
            const SizedBox(height: 20,),
             
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                B3Medium(text: 'Total Wallet Recharged:', color: AppColors.brandNeutral900,),
                B3Medium(text: '$walletAmmount', color: AppColors.brandPrimary700,),

            ],),

            const SizedBox(height: 8,),
          
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                B3Medium(text: 'Wallet Balance:', color: AppColors.brandNeutral900,),
                B3Medium(text: '$walletBalance', color: AppColors.brandPrimary700,),

            ],),     
          ],
        ))
      ],
    )
        ,
      ),
    );
    
  }
  
  Widget _buildEnvelopeWidgets({required String title, required String imageWidget, required int envelopesConsume, required int noofEnvelopes}) {
    return Card(
     shadowColor: const Color(0x1B4BB91F),
     shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8), // rounded corners
          ),
     child: Container(
        padding: const EdgeInsets.all(12),
        child: Row(  
     
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 40,
          width: 40,
         
          decoration:BoxDecoration(
            borderRadius: BorderRadius.circular(100),
               color: AppColors.brandSecondary100,
          ),
          child: Center(child: SvgPicture.asset(imageWidget,width: 24,height: 24,color: AppColors.brandSecondary800,) ,),
        ),
       const SizedBox(width: 12,),
       Expanded( child: 
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B3Regular(text: title,color: AppColors.brandNeutral900,),
            const SizedBox(height: 10,),
            B3Medium(text: '${envelopesConsume}/${noofEnvelopes} envelopes left', color: AppColors.brandNeutral900,),
                 
          ],
        ))
      ],
    )
        ,
      ),
    );
  }
  
  Widget _buildAccountTypeWidget({
  required String title,
  required String imageWidget,
  required bool isEnvelope,
}) {
  return Card(
    shadowColor: const Color(0x1B4BB91F),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
    child: Container(
      padding: const EdgeInsets.all(12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: 40,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: AppColors.brandSecondary100,
            ),
            child: Center(
              child: SvgPicture.asset(
                imageWidget,
                width: 24,
                height: 24,
                color: AppColors.brandSecondary800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    B3Regular(
                      text: title,
                      color: AppColors.brandNeutral900,
                    ),
                    B3Regular(
                      text: isEnvelope ? 'Envelope' : 'User',
                      color: AppColors.brandPrimary700,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ExpandableText(
                  text: isEnvelope
                      ? 'Envelope-based plans allow an unlimited number of internal and external users to initiate and sign documents, with usage measured in envelopes—each envelope comprising up to 10 documents'
                      : 'User plans permit a limited number of internal users—those who can initiate and manage documents via the dashboard—to send an unlimited number of documents to any number of external recipients for signing',
                      style: TextStyles.b3Medium(color: AppColors.brandNeutral900),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
  
}


}