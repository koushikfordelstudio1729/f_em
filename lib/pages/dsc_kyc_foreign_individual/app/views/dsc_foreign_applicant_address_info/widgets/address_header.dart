import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AddressHeader extends StatelessWidget {
  final String name;
  final String mobileNumber;
  final VoidCallback onBack;
  final VoidCallback onEdit;

  const AddressHeader({
    super.key,
    required this.name,
    required this.mobileNumber,
    required this.onBack,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onBack,
          child: SvgPicture.asset(
            AppIcons.leftArrowIcon,
            width: 24,
            height: 24,
            colorFilter: const ColorFilter.mode(
              AppColors.brandNeutral900,
              BlendMode.srcIn,
            ),
          ),
        ),
        const SizedBox(height: 16),
        H1Medium(
          text: 'Hi $name',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 4),
        B3Medium(
          text: 'Welcome to our easy way of purchasing DSC',
          color: AppColors.brandNeutral600,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            B3Medium(
              text: mobileNumber,
              color: AppColors.brandNeutral900,
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: onEdit,
              child: SvgPicture.asset(
                AppIcons.editIcon,
                width: 18,
                height: 18,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral900,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
