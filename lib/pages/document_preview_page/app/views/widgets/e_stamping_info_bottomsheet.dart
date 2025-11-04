import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class EStampingInfoBottomsheet extends ConsumerWidget {
  const EStampingInfoBottomsheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsetsDirectional.only(
        start: 16.0,
        end: 16.0,
        top: 16.0,
        bottom: 6.0,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 124.0,
            child: SvgPicture.asset(AppImages.estampingInfoImage),
          ),
          const SizedBox(height: 25.0),
          B2Medium(
            text:
                'You’ll be asked to enter the financial or operational contract details in the further steps. The first signatory will be considered as the first party to the contract.',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 24.0),
          B2Medium(
            text:
                'The eStamping service is offered by NeSL (a body created under the Indian Bankruptcy Code)',
            color: AppColors.brandNeutral600,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40.0),
          SizedBox(
            width: double.maxFinite,
            child: SolidButtonWidget(
              label: 'Okay',
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }
}
