import 'package:em_signer_flutter/commons/components/button/domain/entities/button_entity.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'base_button_widget.dart';

class SolidButtonWidget extends BaseButtonWidget {
  final Color? backgroundColor; // Optional background color
  final Color? disableBackgroundColor;
  final BorderSide? border; // Optional border

  SolidButtonWidget({
    required String label,
    Color? labelColor,
    String? iconPath,
    bool isLeadingIcon = true,
    bool isEnabled = true,
    this.backgroundColor, // Accept custom background color
    this.disableBackgroundColor,
    this.border, // Accept custom border
    required super.onPressed,
    super.isLoading = false,
    super.key,
  }) : super(
          entity: ButtonEntity(
            label: label,
            labelColor: labelColor ?? AppColors.brandPrimary50,
            iconPath: iconPath,
            isLeadingIcon: isLeadingIcon,
            isEnabled: isEnabled,
            isSolid: true,
          ),
        );

  @override
  Widget buildButtonContent(BuildContext context) {
    return SizedBox(
      height: 48.0,
      child: ElevatedButton(
        onPressed: entity.isEnabled ? onPressed : null,
        style: ElevatedButton.styleFrom(
          disabledBackgroundColor:
              disableBackgroundColor ?? AppColors.brandPrimary300,
          backgroundColor: backgroundColor ?? AppColors.brandPrimary600,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
            side: border ?? BorderSide.none, // Use custom border or none
          ),
        ),
        child: FittedBox(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isLoading)
                buildLoadingIndicator()
              else ...[
                if (entity.isLeadingIcon) buildIcon(),
                if (entity.iconPath != null) const SizedBox(width: 8),
                buildLabel(),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
