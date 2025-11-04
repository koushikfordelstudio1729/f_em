import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/account_details_widgets/biometric_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/account_details_widgets/change_password_widget.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AccountDetailsSecurityWidget extends ConsumerWidget{
  const AccountDetailsSecurityWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    
    return Column(
        mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B4Medium(
          text: 'Security',
          color: AppColors.brandNeutral500,
        ),
        const SizedBox(height: 8,),
        const ChangePasswordWidget(),
        const SizedBox(height: 12,),
        const BiometricWidget(),
       
      ],
    );
  }
  

}