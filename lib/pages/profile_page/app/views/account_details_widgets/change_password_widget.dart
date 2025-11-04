import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/account_details_providers/change_password_page_provider.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class ChangePasswordWidget extends ConsumerWidget{
  const ChangePasswordWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.read(changePasswordTextfieldProvider);
    return Container(
          height: 50,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.brandNeutral200, width: 1)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(11, 12, 14, 12),
                  child:  SvgPicture.asset(
                AppIcons.lockIcon,
                color: AppColors.brandPrimary600,
                width: 24,
                height: 24,
              ),
                ),

                Expanded(child: 
               Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child:SizedBox(
                  child:H4Medium(text: 'Change password',color: AppColors.brandNeutral900,), 
                )
                ),
                ),
              GestureDetector(
                onTap: (){ 
                ref.watch(changePasswordTextfieldProvider.notifier).fetchPasswordSettings(ref, context, true);
                },
                child:
              Padding(
              padding: const EdgeInsetsDirectional.all(11),
              child:  SvgPicture.asset(
                AppIcons.rightArrowIcon,
                width: 24,
                height: 24,
              ), 
              ) ,
              )
             
      ],
             
             
            
            )
          );
  }
  

}
