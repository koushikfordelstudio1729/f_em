import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/text_styles.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/signing_order_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class SigningOrderDelegateWidget extends ConsumerWidget{
  final String name;
  final String email;
  final int signerType;
  final String status;
  

  const SigningOrderDelegateWidget({super.key, required this.name,required this.email,required this.signerType,required this.status});

  @override
  Widget build(BuildContext context,WidgetRef ref) {

    final viewmodel = ref.read(signingOrderPageProvider.notifier);
   
   return Container(
    padding:const EdgeInsets.all(8),
   decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(8),
    boxShadow:const [ BoxShadow(
                color: Color.fromRGBO(28, 100, 242, 0.04),
                offset: Offset(0, 8),
                blurRadius: 12,
                spreadRadius: 0,
              ), ]
   ),
   child: 
    Row(
       mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width:200,
          child:
        Expanded( 
          child:
           Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text.rich(
                TextSpan(
                  text: name,
                  style: TextStyles.b3Bold().copyWith(color: AppColors.brandNeutral900),
                  children: [
                    TextSpan(
                      text:signerType == 1 ? AppLocalizations.of(context)!.signer_b : AppLocalizations.of(context)!.reviewer_b,
                      style: TextStyles.b4Medium().copyWith(color: AppColors.brandNeutral900),
                    ),
                  ],
                ),
                softWrap: true, // Enable text wrapping
                overflow: TextOverflow.visible, // Allow text to wrap instead of truncating
              ),
              B4Medium(text: email),
            ],
          ),
        ),),
        const Spacer(),
        Container(
          height: 20,
          padding: const EdgeInsets.fromLTRB(8, 0, 8, 0),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            color: viewmodel.getColor(status),
          ),
          child: Center(
            child: B4Medium(
              text: status == AppLocalizations.of(context)!.delegate_pending
                  ? AppLocalizations.of(context)!.yet_to_sign
                  : viewmodel.getSignerStatus(status, signerType),
              color: viewmodel.TextgetColor(status),
            ),
          ),
        ),
      ],
    ),

   );
  }
  

}