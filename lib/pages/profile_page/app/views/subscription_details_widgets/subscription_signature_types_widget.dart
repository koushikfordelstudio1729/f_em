import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/profile_page/app/providers/subscription_details_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SubscriptionSignatureTypesWidget extends ConsumerWidget 
{
  const SubscriptionSignatureTypesWidget({super.key});
  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final viewmodel = ref.watch(subscriptionDetailsProvider);
    return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                    const SizedBox(height: 12,),
                    _buildSignatureType('Internal users', viewmodel.getSignatureTypes(isInternalUser: true, context: context)),
                     const SizedBox(height: 12,),
                    _buildSignatureType('External users', viewmodel.getSignatureTypes(isInternalUser: false, context: context))
                ],
              );

  }
  Widget _buildSignatureType(String title,String value)
  {
    return  Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          B3Regular(text: title,color: AppColors.brandNeutral500),
          const SizedBox(height: 4,),
            Container(
              width:267,
              child: B2Medium(
                text: value,
                color: AppColors.brandNeutral900,
                softWrap: true,
                overflow: TextOverflow.visible,
              ),
            ),
         
        ],
      );
  }


}