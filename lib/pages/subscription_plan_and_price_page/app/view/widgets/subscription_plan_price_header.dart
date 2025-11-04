import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';

class SubscriptionPlanPriceHeader extends StatelessWidget {
  const SubscriptionPlanPriceHeader({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFE0EFFF),
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Container(
      height: 64,
      padding: const EdgeInsetsDirectional.all(16.0),
      decoration: const BoxDecoration(
        color: Color(0xFFE0EFFF),
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
          ),
          H3Medium(
            text: 'Subscription Plans & Pricing',
            color: AppColors.brandNeutral900,
          )
        ],
      ),
    );
  }
}
