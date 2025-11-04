import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class EditEnvelopeButtonWidget extends StatelessWidget {
  final GlobalKey? buttonKey;
  final bool hasWhiteBorder;
  final VoidCallback onTap; // External callback for handling tap

  const EditEnvelopeButtonWidget({
    super.key,
    this.buttonKey,
    this.hasWhiteBorder = false,
    required this.onTap, // Make onTap a required parameter
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      key: buttonKey,
      padding: const EdgeInsets.all(6),
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: hasWhiteBorder ? AppColors.brandNeutral100 : Colors.transparent,
      ),
      child: GestureDetector(
        onTap: onTap, // Use the external onTap function
        child: Container(
          width: 32,
          height: 32,
          padding: const EdgeInsets.all(4),
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: Colors.transparent,
          ),
          child: SvgPicture.asset(
            AppIcons.editIcon,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
