import 'package:em_signer_flutter/commons/components/button/app/views/base_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/domain/entities/button_entity.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class IconButtonWidget extends BaseButtonWidget {
  final double height;
  final double width;

  IconButtonWidget({
    super.key,
    required super.onPressed,
    required String iconPath,
    Color? backgroundColor,
    Color? iconColor,
    bool isLeadingIcon = true,
    bool isEnabled = true,
    super.isLoading = false,
    this.height = 32,
    this.width = 32,
  }) : super(
          entity: ButtonEntity(
            iconPath: iconPath,
            isLeadingIcon: isLeadingIcon,
            isEnabled: isEnabled,
            isSolid: true,
            iconColor: iconColor,
            backgroundColor: backgroundColor ?? Colors.transparent,
          ),
        );

  @override
  Widget buildButtonContent(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          disabledBackgroundColor: AppColors.brandNeutral50,
          backgroundColor: entity.backgroundColor ?? AppColors.brandNeutral100,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4.0),
          ),
          elevation: 0.0,
        ),
        child: FittedBox(
          child: SvgPicture.asset(
            entity.iconPath ?? AppIcons.downArrowIcon,
            width: 20,
            height: 20,
          ),
        ),
      ),
    );
  }
}
