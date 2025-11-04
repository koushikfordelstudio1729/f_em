import 'dart:ui';

import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';

class SigningOption {
  final String name;
  final String icon;
  final Color iconColor;
  final Color backgroundColor;
  final Color textColor;
  final PlaceholderType type;

  SigningOption({
    required this.name,
    required this.icon,
    required this.type,
    this.iconColor = AppColors.accentIndigo700,
    this.backgroundColor = AppColors.accentPurple100,
    this.textColor = AppColors.brandNeutral900,
  });
}
