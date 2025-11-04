
import 'package:em_signer_flutter/pages/profile_page/app/views/account_details_widgets/account_details_security_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/account_details_widgets/account_details_widget.dart';
import 'package:em_signer_flutter/pages/profile_page/app/views/widgets/profile_page_header_widget.dart';
import 'package:flutter/material.dart';

class  AccountDetailsHomeWidget extends StatelessWidget {
  const AccountDetailsHomeWidget({super.key});
  @override
  Widget build(BuildContext context) {
   return  Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 12, 16),
    child: SizedBox(
      height: MediaQuery.of(context).size.height*0.46,
      child:  const Column(
        children: [
        ProfilePageHeaderWidget(heading: 'Account details'),
        SizedBox(height: 16,),
        AccountDetailsWidget(), 
        SizedBox(height: 24,),
        AccountDetailsSecurityWidget(),
         
        ],
      ),

    ),
   );
  }
  
  
}