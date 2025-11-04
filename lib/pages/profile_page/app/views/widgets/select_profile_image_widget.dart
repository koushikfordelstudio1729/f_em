import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/profile_image_picker_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';

class SelectProfileImageWidget extends ConsumerWidget{
  const SelectProfileImageWidget({super.key});

   @override
   Widget build(BuildContext context, WidgetRef ref) {
     final viewModel = ref.read(profieImageProvider.notifier);
    

    return Container(
        padding: const EdgeInsetsDirectional.all(16),
        //height: 192,
        height: MediaQuery.of(context).size.height * 0.26,
        child:  
        Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: 
        [
          ListTile(
            leading:  SvgPicture.asset(AppIcons.cameraIcon,width: 24,height: 24,color: AppColors.brandPrimary600,),
            title: H4Medium(text: 'Take Photo',color: AppColors.brandNeutral900,),
            onTap: () {
              viewModel.pickImage(ImageSource.camera,context,ref);
            },
             ),
          
           ListTile(
           leading: SvgPicture.asset(AppIcons.photoAlbumIcon,width: 24,height: 24,color: AppColors.brandPrimary600,),
            title: H4Medium(text: 'Choose from gallery',),
            onTap: () {
                viewModel.pickImage(ImageSource.gallery,context,ref);
            },
             ),
            ListTile(
            leading: SvgPicture.asset(AppIcons.minusCircleIcon,width: 24,height: 24,color: AppColors.stateRed600,),
            title: H4Medium(text: 'Remove image',color:AppColors.stateRed600 ,),
            onTap: (){
              viewModel.removeImage(context,ref);

            },
             )
         ],
      ),
       )
          ;
     
   }


}