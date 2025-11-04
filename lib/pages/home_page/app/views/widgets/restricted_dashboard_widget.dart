import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../commons/constants/app_colors.dart';
import '../../../../../commons/utils/services/auth_notifier.dart';

class RestrictedDashboardWidget extends ConsumerWidget {
  const RestrictedDashboardWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: Padding(
          padding: const EdgeInsetsDirectional.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsetsDirectional.all(16),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.cancel,
                      color: AppColors.stateRed900,
                      size: 32,
                    ),
                    const SizedBox(
                      width: 8,
                    ),
                    B1Bold(
                      text: 'Authorization failed',
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 54,
              ),
              Center(child: 
              B2Medium(
                  text:
                      'You are not authorized to access dashboard. Please contact administrator', textAlign: TextAlign.center,),),
              const SizedBox(height: 60,),
              // SolidButtonWidget(
              //     label: 'Back to login',
              //     backgroundColor: AppColors.brandPrimary500,
              //     labelColor: AppColors.white,
                  
              //     onPressed: () {
              //       ref.read(authProvider.notifier).logout();
              //     }),

              TextButton(onPressed: (){
                ref.read(authProvider.notifier).logout();
              }, 
              style: TextButton.styleFrom(
                padding: const EdgeInsetsDirectional.symmetric(vertical: 12, horizontal: 24),
                backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                  side: BorderSide(
                    color: Colors.grey[300]!,
                    width: 1,
                  ),
                ),
              ),
              child: const Text('Back to Login', style: TextStyle(
                color: Colors.black, 
                fontSize: 16,
                fontWeight: FontWeight.normal
              ),))
            ],
          )),
    );
  }
}
