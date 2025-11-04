import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/components/custom_card/custom_info_card.dart';
import 'package:flutter/material.dart';

class AddressProductSummary extends StatelessWidget {
  const AddressProductSummary({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B1Medium(
          text: 'Product summary',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 12),
        const CustomInfoCard(
          items: [
            InfoItem(label: 'Class type', value: 'Class 3'),
            InfoItem(label: 'User type', value: 'Foreign individual'),
            InfoItem(label: 'Certificate type', value: 'Signature'),
            InfoItem(label: 'Validity', value: '2 years'),
          ],
          iconAsset: '',
        ),
      ],
    );
  }
}
