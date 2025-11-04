import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:go_router/go_router.dart';

class BulkDscSuccessBottomsheet extends StatelessWidget {
  const BulkDscSuccessBottomsheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            AppIcons.dscSubmitIcon,
            width: 72,
            height: 72,
          ),
          const SizedBox(height: 24),
          H2Medium(
            text: 'Bulk DSC request submitted\nsuccessfully!',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: SolidButtonWidget(
              label: 'Got it',
              onPressed: () {
                context.push('/buy-renew-dsc-home');
              },
              backgroundColor: AppColors.brandPrimary600,
              disableBackgroundColor: AppColors.brandPrimary300,
              labelColor: AppColors.brandPrimary50,
              border: BorderSide.none,
            ),
          ),
        ],
      ),
    );
  }
}
