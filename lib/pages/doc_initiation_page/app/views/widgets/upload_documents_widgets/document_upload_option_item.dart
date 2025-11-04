import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class DocumentUploadOptionItem extends StatelessWidget {
  final String title;
  final String iconPath;
  final VoidCallback onTap;

  const DocumentUploadOptionItem({
    super.key,
    required this.title,
    required this.iconPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SvgPicture.asset(
              iconPath,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                AppColors.brandPrimary600,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(child: H4Medium(text: title)),
          ],
        ),
      ),
    );
  }
}
