import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';

class PlaceholderOptionsEntity {
  final String name;
  final String icon;
  final Color iconColor;
  final Color backgroundColor;
  final Color textColor;
  final PlaceholderType? type;
  final VoidCallback? onTap;

  PlaceholderOptionsEntity({
    required this.name,
    required this.icon,
    this.iconColor = AppColors.brandNeutral900,
    this.backgroundColor = Colors.white,
    this.textColor = AppColors.brandNeutral900,
    this.type,
    this.onTap,
  });

  // Helper method to create action options (delete, edit, etc.)
  factory PlaceholderOptionsEntity.action({
    required String name,
    required String icon,
    required Color iconColor,
    required Color backgroundColor,
    required Color textColor,
    required VoidCallback onTap,
  }) {
    return PlaceholderOptionsEntity(
      name: name,
      icon: icon,
      iconColor: iconColor,
      backgroundColor: backgroundColor,
      textColor: textColor,
      onTap: onTap,
    );
  }
}
