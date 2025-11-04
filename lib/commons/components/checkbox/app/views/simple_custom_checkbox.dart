import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SimpleCustomCheckbox extends StatelessWidget {
  final bool isSelected;
  final VoidCallback onTap;
  final double size;

  const SimpleCustomCheckbox({
    super.key,
    required this.isSelected,
    required this.onTap,
    this.size = 24,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: size,
        height: size,
        child: isSelected
            ? SvgPicture.asset(
                AppIcons.checkboxCheckedIcon,
                key: const ValueKey('checkedIcon'),
                width: size,
                height: size,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandPrimary600,
                  BlendMode.srcIn,
                ),
              )
            : SvgPicture.asset(
                AppIcons.checkboxUncheckedIcon,
                key: const ValueKey('uncheckedIcon'),
                width: size,
                height: size,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral700,
                  BlendMode.srcIn,
                ),
              ),
      ),
    );
  }
}
