import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DownloadCertificateHeader extends StatelessWidget {
  final VoidCallback onBackPressed;

  const DownloadCertificateHeader({
    super.key,
    required this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onBackPressed,
          child: SvgPicture.asset(
            AppIcons.leftArrowIcon,
            height: 24,
            width: 24,
          ),
        ),
        const SizedBox(height: 16),
        H1Medium(
          text: 'Download certificate',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 4),
        B3Medium(
          text: 'Please enter password to download the certificate.',
          color: AppColors.brandNeutral700,
        ),
      ],
    );
  }
}
