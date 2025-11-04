import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:flutter/material.dart';

class CustomerListHeader extends StatelessWidget {
  final VoidCallback onReferCustomerPressed;

  const CustomerListHeader({
    super.key,
    required this.onReferCustomerPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Customer list',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: ShapeDecoration(
            color: const Color(0xFFFFF6F1),
            shape: DashedBorder(
              color: const Color(0xFFFDAB7A),
              dashWidth: 5,
              dashSpace: 6,
              strokeWidth: 1,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: B4Medium(
                  text:
                      "Refer a customer to eMudhra and earn commission when they purchase a DSC.",
                  color: AppColors.brandNeutral500,
                ),
              ),
              const SizedBox(width: 19),
              SolidButtonWidget(
                label: "Refer customer",
                onPressed: onReferCustomerPressed,
                isEnabled: true,
                isLoading: false,
                backgroundColor: AppColors.brandPrimary600,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
