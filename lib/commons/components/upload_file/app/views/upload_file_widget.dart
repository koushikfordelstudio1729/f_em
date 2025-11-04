import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/theming/dashed_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class UploadFileWidget extends StatelessWidget {
  final String title;
  final String subTitle;
  final VoidCallback onTap;
  final Color borderColor;

  const UploadFileWidget({
    super.key,
    required this.title,
    required this.subTitle,
    required this.onTap,
    this.borderColor = AppColors.brandNeutral400,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(8),
        decoration: ShapeDecoration(
          shape: DashedBorder(
            color: borderColor,
            dashWidth: 5,
            dashSpace: 6,
            strokeWidth: 1,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: AppColors.brandPrimary50,
              ),
              padding: const EdgeInsets.all(7),
              child: SvgPicture.asset(
                AppIcons.fileUploadIcon,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandPrimary600,
                  BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                H4Medium(
                  text: title,
                  color: AppColors.brandPrimary600,
                ),
                const SizedBox(height: 4),
                B4Regular(text: subTitle),
              ],
            )
          ],
        ),
      ),
    );
  }
}
