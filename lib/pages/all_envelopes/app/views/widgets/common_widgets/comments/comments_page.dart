import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/comments_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class CommentsPage extends ConsumerWidget
{
  final void Function(String action) onButtonPressed;
  final String subscriberId;
  final int index;
  final bool isFromEditCommentPage;
  const CommentsPage({super.key,required this.index,required this.onButtonPressed,required this.subscriberId,required this.isFromEditCommentPage});

  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    final viemodel = ref.read(commentsPageProvider.notifier);
    final listOfComments = viemodel.getCommentsList();

    return Container(
      child:Column(
        children: [
          Padding(
              padding: const EdgeInsets.only(bottom: 16.0), // Adds space between cards
              child: _buildCommentCard(listOfComments.elementAt(index),ref,subscriberId, context)
              
            ),
        ],
      )
      );
   
  
  }
  Widget _buildCommentCard(CommentsEntity comments,WidgetRef ref,String subscriberId, BuildContext context)
  {
    final parsedDate = ref.read(commentsPageProvider.notifier).getParsedDate(comments.commentTime??'');
    
    return  Row(
   
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
      children: [ 

        Container(
         height: 32,
         width: 32,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            color: AppColors.accentIndigo100
          ),
           child: Center(child: B4Bold(text: Utils.getInitials(comments.userName??''),color: AppColors.accentIndigo700,),),
        ),
       const SizedBox(width: 8,),
      Expanded(child: 
       Container(
        padding: const EdgeInsets.all(12),
       
       decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            color: subscriberId==comments.subscriberId?AppColors.white:AppColors.brandNeutral100,
            border: Border.all(color:subscriberId==comments.subscriberId?AppColors.brandNeutral200:AppColors.brandNeutral100,width: 1),
            
            boxShadow: comments.subscriberId == subscriberId?const [
              BoxShadow(
               color: AppColors.brandNeutral200, // Shadow color
              blurRadius: 12,           // Blur amount
              spreadRadius: 0,          // Spread amount
        
              ),]:null
          ),
        child:  Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            B4Bold(text: comments.userName??'',color:AppColors.brandNeutral500 ,),
            const SizedBox(height: 2,),
            Container(
              child:   B3Medium(text: comments.comment??'',color: AppColors.brandNeutral900,softWrap: true,
                overflow: TextOverflow.visible,),
            )
,          
            const SizedBox(height: 6,),
            B4Medium(text:  'Posted on $parsedDate',color: AppColors.brandNeutral500,),
            const SizedBox(height: 8,),
            comments.subscriberId == subscriberId?_build_YOU_CTA_Widget(isFromEditCommentPage, context):
           SizedBox( height: 40, child:_build_CTA_Widget(context))
            
          ],
        ),
       ))
       

      ],
    );
  }
  
 Widget _build_CTA_Widget(BuildContext context)
  {
    return Row(
      children: [
       
          SvgPicture.asset(AppIcons.replyIcon,color: AppColors.brandPrimary700,height: 16,width: 16,),
          const  SizedBox(width: 5,),
          GestureDetector(onTap: (){
           onButtonPressed(AppLocalizations.of(context)!.reply);
          }
          ,
          child:  B4Bold(text: AppLocalizations.of(context)!.reply ?? 'Reply',color: AppColors.brandPrimary700,)
          )
           


      ],
    );
  }
  
    
 Widget _build_YOU_CTA_Widget(bool isEditScreen, BuildContext context)
   {



    return IgnorePointer(
  ignoring: isEditScreen, // Set this to true to disable the container
  child: Opacity(
    opacity: isEditScreen ? 0.5 : 1.0, // Dim the container when disabled
    child: Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                AppIcons.deleteIcon,
                color: AppColors.stateRed700,
                height: 16,
                width: 16,
              ),
              const SizedBox(
                width: 5,
              ),
              GestureDetector(
                  onTap: () {
                    onButtonPressed('Delete');
                  },
                  child: B4Bold(
                    text: AppLocalizations.of(context)!.delete ?? 'Delete',
                    color: AppColors.stateRed700,
                  ))
            ],
          ),
          const SizedBox(
            width: 16,
          ),
          Row(
            children: [
              SvgPicture.asset(
                AppIcons.editIcon,
                color: AppColors.brandPrimary700,
                height: 16,
                width: 16,
              ),
              const SizedBox(
                width: 5,
              ),
              GestureDetector(
                  onTap: () {
                    onButtonPressed('Edit');
                  },
                  child: B4Bold(
                    text: AppLocalizations.of(context)!.edit ?? 'Edit',
                    color: AppColors.brandPrimary700,
                  ))
            ],
          )
        ],
      ),
    ),
  ),
);
  }
  
}