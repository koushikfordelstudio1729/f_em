import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class TemplatePreviewHeader extends StatelessWidget {
  final String title;
  final bool isEditIcon;
  final bool isBoxShadow;

  const TemplatePreviewHeader({
    super.key,
    required this.title,
    this.isEditIcon = true,
    this.isBoxShadow = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        boxShadow: isBoxShadow
            ? const [
                BoxShadow(
                  color: Color.fromRGBO(28, 100, 242, 0.04),
                  offset: Offset(0, 8),
                  blurRadius: 12,
                  spreadRadius: 0,
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            icon: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.all(16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: H3Medium(
                    text: title,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                if (isEditIcon)
                  IconButton(
                    onPressed: () {},
                    icon: SvgPicture.asset(
                      AppIcons.editIcon,
                      height: 20,
                      width: 20,
                    ),
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
