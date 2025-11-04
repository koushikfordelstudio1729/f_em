import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';

class FormatButton extends StatelessWidget {
  final String icon;
  final bool isSelected;
  final VoidCallback onPressed;

  const FormatButton({
    Key? key,
    required this.icon,
    required this.isSelected,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(4),
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(4),
            color: isSelected
                ? AppColors.brandPrimary100
                : AppColors.brandNeutral200,
            border: isSelected
                ? Border.all(color: AppColors.brandPrimary700, width: 1)
                : null,
          ),
          child: Center(
            child: SizedBox(
              width: 20.0,
              height: 20.0,
              child: SvgPicture.asset(
                icon,
                colorFilter: ColorFilter.mode(
                  isSelected
                      ? AppColors.brandPrimary600
                      : AppColors.brandNeutral600,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
