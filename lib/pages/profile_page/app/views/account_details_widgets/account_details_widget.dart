import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class AccountDetailsWidget extends ConsumerWidget
{
  const AccountDetailsWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
     final state = ref.watch(profileDataProvider);
   return Container(
      height: 67,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(12),
      color: AppColors.brandNeutral100,
        
      ),
     child: Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(padding: const EdgeInsets.fromLTRB(12, 24, 12, 24),
          child:  SvgPicture.asset(AppIcons.mailIcon,height: 20,width: 20,),
          )
         ,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              B4Medium(text: 'Account email id',color: AppColors.brandNeutral500,),
              H4Regular(text: state.profileDetailsEntity!.emailId??'',color: AppColors.brandNeutral900)

            ],
          )
          
        ],
      )

    );
  }

}