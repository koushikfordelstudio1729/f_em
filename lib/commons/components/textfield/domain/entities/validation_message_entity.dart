import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';

class ValidationMessage {
  final String message;
  final String iconPath;
  final bool isValid;
  final Color color; // Add color property

  ValidationMessage(
    this.message,
    this.iconPath, {
    this.isValid = false,
    this.color = AppColors.stateRed600,
  });

  @override
  String toString() {
    return 'ValidationMessage(message: $message, iconPath: $iconPath, isValid: $isValid, color: $color)';
  }
}
