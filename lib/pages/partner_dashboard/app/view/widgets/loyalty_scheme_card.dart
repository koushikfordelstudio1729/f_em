import 'dart:ffi';

import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class LoyaltySchemeCard extends StatelessWidget {
  final VoidCallback onReferDscApplication;
  const LoyaltySchemeCard({super.key, required this.onReferDscApplication});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFBF1FF),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFF7E3FF)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A1B4BB9),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Loyalty scheme',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w500,
              color: AppColors.brandNeutral900,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.only(right: 33),
            child: B3Medium(
              text:
                  '5% extra commission will be paid on DSC base price once the specified quarterly target count of is achieved',
              color: AppColors.brandNeutral600,
            ),
          ),
          const SizedBox(height: 12),
          const Text.rich(
            TextSpan(
              text: 'Application processed: ',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF758295),
                fontWeight: FontWeight.w400,
              ),
              children: [
                TextSpan(
                  text: '17/250',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                onReferDscApplication();
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: AppColors.brandPrimary600),
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'Refer DSC application',
                style: TextStyle(
                  color: AppColors.brandPrimary600,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
