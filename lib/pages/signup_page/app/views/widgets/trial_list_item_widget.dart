import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TrialListItemWidget extends StatelessWidget {
  final String text;
  final String iconPath;

  const TrialListItemWidget(
      {super.key, required this.text, required this.iconPath});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
            width: 40.0,
            height: 40.0,
            decoration: BoxDecoration(
              color: AppColors.brandPrimary50,
              borderRadius: BorderRadius.circular(4.0),
            ),
            child: Center(
              child: SvgPicture.asset(
                iconPath,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandPrimary700,
                  BlendMode.srcIn,
                ),
              ),
            )),
        const SizedBox(width: 10.0),
        B3Medium(text: text),
      ],
    );
  }
}
