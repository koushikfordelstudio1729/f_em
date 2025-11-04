import 'dart:convert';
import 'dart:typed_data';

import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_details_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_image_picker_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/select_profile_image_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class ProfileDetailsImageWidget extends ConsumerWidget{
  const ProfileDetailsImageWidget({super.key});


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(profileDataProvider);
  Uint8List? imageBytes;
    if(state.profileImage.isNotEmpty)
    {
          imageBytes = base64Decode(state.profileDetailsEntity?.profileImage??'');
    }
    final selectedImage = ref.watch(profieImageProvider);
    
     if(selectedImage!=null)
    {
          imageBytes = base64Decode(selectedImage);
    }
    return   Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                  
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(100),
                        color: AppColors.accentPurple50,
                        
                        ),
                    child: Container(
                      alignment: Alignment.center,
                      width: double.infinity,
                      height: 32,
                      child: state.profileImage.isEmpty&&selectedImage ==null?
                         H1Bold(
                        text: Utils.getInitials(state.profileDetailsEntity?.fullName??''),
                        color: AppColors.accentPurple800,
                      ): 
                        ClipOval(child: 
                      Image.memory(
                      imageBytes!,
                      height: 64,
                      width: 64,
                      fit: BoxFit.fill,
                    )  
                    ),)
                  ),
                  if(state.isEditMode)
                  GestureDetector(
                    onTap:() {
                      openCustomBottomSheet(context: context, child: const SelectProfileImageWidget());
                    } ,
                    
                    child:Container(
                    width: 25,
                    height: 25,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: AppColors.brandPrimary50,
                        border: Border.all(
                            width: 1, color: AppColors.brandPrimary600)),
                    child: Container(
                      width: 15,
                      height: 15,
                      padding: const EdgeInsetsDirectional.all(4),
                      child: SvgPicture.asset(
                          width: 12,
                          height: 12,
                          color: AppColors.accentPurple500,
                          AppIcons.editIcon),
                    ),
                  ),)
               
                ],
              );
  }

}