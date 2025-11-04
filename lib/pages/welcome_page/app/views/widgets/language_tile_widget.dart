import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class LanguageTileWidget extends StatefulWidget {
  final String language;
  final bool isSelected;
  final Function() onTap;

  const LanguageTileWidget({
    super.key,
    required this.language,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<LanguageTileWidget> createState() => _LanguageTileWidgetState();
}

class _LanguageTileWidgetState extends State<LanguageTileWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsetsDirectional.only(bottom: 20.0),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: widget.isSelected
                  ? B3Bold(
                      text: widget.language,
                      color: AppColors.brandPrimary600,
                    )
                  : B3Medium(
                      text: widget.language,
                      color: AppColors.brandNeutral700,
                    ),
            ),
            if (widget.isSelected)
              SvgPicture.asset(
                AppIcons.checkIcon,
                colorFilter: const ColorFilter.mode(
                    AppColors.brandPrimary600, BlendMode.srcIn),
              ),
          ],
        ),
      ),
    );
  }
}
