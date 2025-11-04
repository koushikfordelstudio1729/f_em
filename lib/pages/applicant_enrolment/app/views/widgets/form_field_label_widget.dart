import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class FormFieldLabelWidget extends StatelessWidget {
  final String label;
  final bool hasInfoIcon;
  final VoidCallback? onInfoTap;

  const FormFieldLabelWidget({
    super.key,
    required this.label,
    this.hasInfoIcon = false,
    this.onInfoTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        B3Medium(
          text: label,
          color: AppColors.brandNeutral900,
        ),
        if (hasInfoIcon) ...[
          const SizedBox(width: 10),
          GestureDetector(
            onTap: onInfoTap,
            child: SvgPicture.asset(
              AppIcons.infoIcon,
              width: 16,
              height: 16,
              colorFilter: const ColorFilter.mode(
                AppColors.brandNeutral600,
                BlendMode.srcIn,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
