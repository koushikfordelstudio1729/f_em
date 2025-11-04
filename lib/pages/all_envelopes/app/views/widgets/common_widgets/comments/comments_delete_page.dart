import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class CommentsDeletePage extends ConsumerWidget
{
  final String commentId;
  const CommentsDeletePage({super.key,required this.commentId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(commentsPageProvider);
    
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 0),
      height: MediaQuery.of(context).size.height*0.375,
      child:state.isLoading?const Center(child: BackdropLoader(),):
       Column(
        children: [
          SizedBox(
           height: 201,
           child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
            
              Center(child:SvgPicture.asset(AppIcons.deleteComment,width: 121,height: 124,) ,) ,
              const SizedBox(height: 25,),
              H2Medium(text: AppLocalizations.of(context)!.delete_comment ?? 'Delete comment?',color: AppColors.brandNeutral900,),
              const SizedBox(height: 4,),
              B3Medium(text: AppLocalizations.of(context)!.once_deleted_this_comment_cannot_be_restored ??'Once deleted, this comment cannot be restored',color: AppColors.brandNeutral600,)
            
            ],
           ),
          ),
          const Spacer(),
          _cta_widget(context,ref,commentId)
         

        ],
      ),
    );
  }
  Widget _cta_widget(BuildContext context,WidgetRef ref,String commentId)
  {
    final viewModel = ref.read(commentsPageProvider.notifier);
    return SizedBox(
      height: 48,
      child: Row(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            child: OutlinedButtonWidget(
              borderColor: AppColors.brandNeutral900,
              labelColor: AppColors.brandNeutral900,
              label: AppLocalizations.of(context)!.cancel ?? 'Cancel',
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          const SizedBox(
            width: 12.0,
          ),
          Expanded(
              child: SizedBox(
            height: 48,
            child: ElevatedButton(
              onPressed: () {
             viewModel.deleteComment(context,commentId,ref);
           
              
              },
              style: ElevatedButton.styleFrom(
                disabledBackgroundColor: AppColors.brandPrimary300,
                backgroundColor: AppColors.stateRed600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: H4Medium(
                text: AppLocalizations.of(context)!.delete ?? 'Delete',
                color: AppColors.white,
              ),
            ),
          )),
        ],
      ),
    );
  }

}