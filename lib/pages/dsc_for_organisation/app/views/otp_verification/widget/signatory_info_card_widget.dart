import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SignatoryInfoCardWidget extends StatelessWidget {
  final VoidCallback? onInfoTap;

  const SignatoryInfoCardWidget({
    super.key,
    this.onInfoTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: AppColors.accentIndigo200),
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentIndigo900.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 1),
          ),
          BoxShadow(
            color: AppColors.accentIndigo900.withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildPrimaryInfoRow('Name: ', 'Rajiv S. Kakati'),
                const SizedBox(height: 8),
                _buildPrimaryInfoRow('Email: ', 'rajiv.k@emudhra.com'),
                const SizedBox(height: 8),
                _buildPrimaryInfoRow('Mobile: ', '+91 84119 87231'),
                const SizedBox(height: 8),
              ],
            ),
          ),
          Positioned(
            top: 0,
            bottom: 0,
            right: 12,
            child: GestureDetector(
              onTap: onInfoTap,
              child: SvgPicture.asset(
                AppIcons.infoIcon,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral500,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrimaryInfoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        B3Medium(
          text: label,
          color: AppColors.brandNeutral600,
        ),
        const SizedBox(height: 4),
        B3Bold(
          text: value,
          color: AppColors.brandNeutral900,
        ),
      ],
    );
  }
}
