import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SetDownloadPasswordHeader extends StatelessWidget {
  final VoidCallback onBackPressed;

  const SetDownloadPasswordHeader({
    super.key,
    required this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 24),
        GestureDetector(
          onTap: onBackPressed,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0),
            child: SvgPicture.asset(
              AppIcons.leftArrowIcon,
              width: 24,
              height: 24,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: H1Medium(
            text: 'Set password to download',
            color: AppColors.brandNeutral900,
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: B3Medium(
            text: "Create your Password to download your certificate once "
                "it's approved by eMudhra CA. This password will also be "
                "shared with you via SMS and email.",
            color: AppColors.brandNeutral600,
          ),
        ),
        const SizedBox(height: 24),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Divider(
            color: AppColors.brandNeutral300,
            thickness: 1,
            height: 1,
          ),
        ),
      ],
    );
  }
}