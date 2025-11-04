import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';

class CustomerReferSuccessfullyBottomsheet extends StatelessWidget {
  final VoidCallback onOkayPressed;

  const CustomerReferSuccessfullyBottomsheet({
    super.key,
    required this.onOkayPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(AppImages.iconParkSuccess, width: 97, height: 97),
          const SizedBox(height: 24),

          const Text(
            'Customer referred\nsuccessfully!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Color(0xFF333333),
              height: 1.3,
            ),
          ),

          const SizedBox(height: 32),

          SizedBox(
            width: double.infinity,
            child: SolidButtonWidget(
              label: 'Okay',
              isLoading: false,
              isEnabled: true,
              onPressed: onOkayPressed,
              backgroundColor: AppColors.brandPrimary600,
              labelColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
