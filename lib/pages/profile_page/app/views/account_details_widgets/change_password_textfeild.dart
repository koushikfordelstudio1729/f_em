import 'package:em_signer_flutter/commons/components/textfield/app/viewmodels/base_textfield_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/textfield/app/views/base_textfield_widget.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/textfield_entity.dart';
import 'package:em_signer_flutter/commons/components/textfield/domain/entities/validation_message_entity.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/profile_page/app/viewmodels/account_details_viewmodels/change_password_textfeild_viewmodel.dart';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

 class  ChangePasswordTextfeild extends BaseTextfieldWidget{
  final String initialText;
  final String? leadingIconPath;
  final String? trailingIconPath;
  final bool showVisibilityToggle;
  final bool? isConfirmPasswordWidget ;
  final bool? isCurrentPasswordWidget;
  final List<ValidationMessage>? validationMessages;
  
  const ChangePasswordTextfeild( {super.key,
    this.initialText = '',
    this.leadingIconPath,
    this.trailingIconPath,
    this.showVisibilityToggle = true, // Configurable visibility toggle
    bool? enabled,
    bool? readOnly,
    this.isConfirmPasswordWidget = false,
    this.isCurrentPasswordWidget = false,
    this.validationMessages,
    required super.onTextChanged,
  
  }): super(
          hintText: 'Password',
        );
  
   
  @override
  ChangePasswordTextfeildState createState() {
    return ChangePasswordTextfeildState();
  }
  
  
}
class ChangePasswordTextfeildState extends BaseTextfieldWidgetState<ChangePasswordTextfeild>
{
 
  List<ValidationMessage>? validationMessage=[];
  

  @override
  BaseTextFieldViewModel createViewModel() {
      return ChangePasswordTextfeildViewmodel(
      TextFieldEntity(
        text: widget.initialText,
        obscureText: true,
        leadingIconPath: widget.leadingIconPath,
        trailingIconPath: widget.showVisibilityToggle
            ? AppIcons.eyeClosedIcon
            : widget.trailingIconPath,
            validationMessages:widget.validationMessages??[],
      ),
     isConfirmPassword: widget.isConfirmPasswordWidget,
     isCurrentPassword: widget.isCurrentPasswordWidget

    );

   
  }
  @override
  Widget? buildTrailingIcon(TextFieldEntity state) {
   // if (state.text.isNotEmpty)
     {
      final isValid = viewModel.isValid(state.text);

      if (viewModel is ChangePasswordTextfeildViewmodel &&
          (viewModel as ChangePasswordTextfeildViewmodel).showVisibilityToggle) {
        return Padding(
          padding:
              const EdgeInsetsDirectional.only(end: 16.0), // Add right padding
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: 18.0,
                height: 18.0,
                child: isValid
                    ? SvgPicture.asset(
                        AppIcons.checkCircleIcon,
                        height: 18.0,
                        width: 18.0,
                        colorFilter: const ColorFilter.mode(
                          AppColors.stateGreen500,
                          BlendMode.srcIn,
                        ),
                      )
                    : null,
              ),
              const SizedBox(
                width: 8.0,
              ),
              GestureDetector(
                onTap: viewModel.toggleObscureText,
                child: SizedBox(
                  width: 18.0,
                  height: 18.0,
                  child: SvgPicture.asset(
                    state.obscureText
                        ? AppIcons.eyeClosedIcon
                        : AppIcons.eyeOpenedIcon,
                    height: 18.0,
                    width: 18.0,
                  ),
                ),
              ),
            ],
          ),
        );
      } else if (state.trailingIconPath != null) {
        return Padding(
          padding: const EdgeInsetsDirectional.only(end: 16.0),
          child: GestureDetector(
            onTap: state.obscureText ? viewModel.toggleObscureText : null,
            child: SizedBox(
              width: 18.0,
              height: 18.0,
              child: SvgPicture.asset(
                state.trailingIconPath!,
                height: 18.0,
                width: 18.0,
              ),
            ),
          ),
        );
      }
    }
    return null;
  }

  
  
  

}