import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/account_details_providers/change_password_page_provider.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/account_details_viewmodels/change_password_textfeild_viewmodel.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/account_details_widgets/change_password_textfeild.dart';

import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/profile_page_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../../commons/components/backdrop_loader/app/views/backdrop_loader.dart';

class ChangePaswordFormWidget extends ConsumerWidget
{
  const ChangePaswordFormWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(changePasswordTextfieldProvider);
    final viewmodel = ref.read(changePasswordTextfieldProvider.notifier);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      child: SizedBox(
        height:MediaQuery.of(context).size.height*0.71,
        child: state.isLoading ?const Center(
        child: BackdropLoader()
        ):
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children:[
          const ProfilePageHeaderWidget(heading: 'Change password'),
          const SizedBox(height: 20,),
         
          B3Medium(text: 'Current Password'),
          const SizedBox(height: 8,),
          ChangePasswordTextfeild(onTextChanged: (String currentPassword) { 
            
            viewmodel.updateCurrentPassword(currentPassword);
             if(state.newPassword == currentPassword){
                ChangePasswordTextfeildViewmodel.currentPwdvalidationMessages = viewmodel.getCurrentNewPwdValidationMsg(); // **Clear messages if matched**
                
              }
                else
              {
                ChangePasswordTextfeildViewmodel.currentPwdvalidationMessages = []; // **Clear messages if matched**
          
              }
              
           },),

          B3Medium(text: 'New Password'),
          const SizedBox(height: 8,),
          ChangePasswordTextfeild(onTextChanged: (String newPassword ) {  
              ref.read(changePasswordTextfieldProvider.notifier).validateText(newPassword);
               viewmodel.updateNewPassword(newPassword);
              if (state.confirmPassword != newPassword) { // **New validation logic**
                ChangePasswordTextfeildViewmodel.validationMessages = viewmodel.isConfirmPasswordValid();
              } 
              else
              {
              ChangePasswordTextfeildViewmodel.validationMessages = [];
               
             
              }
              if(state.currentPassword == newPassword){
                ChangePasswordTextfeildViewmodel.currentPwdvalidationMessages = viewmodel.getCurrentNewPwdValidationMsg(); // **Clear messages if matched**
                
              }
              else
              {
                ChangePasswordTextfeildViewmodel.currentPwdvalidationMessages = []; // **Clear messages if matched**
          
              }
              },
                isCurrentPasswordWidget: true,
               
              
                
          ),


          B3Medium(text: 'Confirm New Password'),
          const SizedBox(height: 8,),
          ChangePasswordTextfeild(onTextChanged: (String confirmPassword) { 

            viewmodel.updateConfirmPassword(confirmPassword);
            
           ChangePasswordTextfeildViewmodel.validationMessages = viewmodel.isConfirmPasswordValid();
          },
           isConfirmPasswordWidget: true,
            ),
                
          const SizedBox(height: 16,),
          buildValidationMessages(state.validationMessages),
          const Spacer(),
          if(viewmodel.isFormValid())
           SizedBox(
            width:double.infinity,
            child:SolidButtonWidget(label: 'Confirm', onPressed: (){
               viewmodel.submitChangepwdRequest(ref, context);
               
               
            }),

          )
        

                  
        ],
      ),
  
        
        )
      
      );
  }
  
  Widget buildValidationMessages(List<ValidationMessage> messages) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: messages.map((message) {
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(
              message.iconPath,
              height: 16.0,
              width: 16.0,
              colorFilter: ColorFilter.mode(
                message.color,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 4.0),
            Flexible(
              child: B4Medium(
                text: message.message,
                color: message.color,
                softWrap: true,
                overflow: TextOverflow.visible,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
  
  
 
}
