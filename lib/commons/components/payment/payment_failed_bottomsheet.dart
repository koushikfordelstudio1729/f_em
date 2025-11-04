import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class PaymentFailedCustomBottomsheet extends StatelessWidget {
  final VoidCallback onRetry;
  final VoidCallback onTryLater;

  const PaymentFailedCustomBottomsheet({
    super.key,
    required this.onRetry,
    required this.onTryLater,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            AppImages.paymentFailed,
            width: 142,
            height: 124,
          ),
          const SizedBox(height: 8),
          H2Medium(
            text: 'Payment Failed',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          B3Medium(
            text:
                'We were unable to process your payment due to an error. Please try again.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: 'Try Later',
                  labelColor: AppColors.brandPrimary600,
                  borderColor: AppColors.brandPrimary600,
                  onPressed: () {
                    Navigator.of(context).pop();
                    onTryLater();
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: SolidButtonWidget(
                  label: 'Retry',
                  onPressed: () {
                    Navigator.of(context).pop();
                    onRetry();
                  },
                  backgroundColor: AppColors.brandPrimary600,
                  disableBackgroundColor: AppColors.brandPrimary300,
                  labelColor: AppColors.brandPrimary50,
                  border: BorderSide.none,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
