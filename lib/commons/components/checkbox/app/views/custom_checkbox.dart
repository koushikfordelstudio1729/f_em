import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomCheckbox extends StatelessWidget {
  final VoidCallback onTap;
  final bool isChecked;
  final String text;
  final double size;

  final bool showReadMore;
  final bool showFullText;
  final VoidCallback? onToggleReadMore;

  const CustomCheckbox({
    super.key,
    required this.onTap,
    required this.isChecked,
    required this.text,
    this.size = 18,
    this.showReadMore = false,
    this.showFullText = false,
    this.onToggleReadMore,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            transitionBuilder: (child, animation) =>
                FadeTransition(opacity: animation, child: child),
            child: isChecked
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
          const SizedBox(width: 8),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style.copyWith(
                      fontSize: 14,
                      color: Colors.black,
                    ),
                children: [
                  TextSpan(text: text),
                  if (showReadMore && onToggleReadMore != null)
                    TextSpan(
                      text: showFullText ? ' Read less' : ' Read more',
                      style: const TextStyle(
                        color: AppColors.brandPrimary600,
                        fontWeight: FontWeight.w600,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = onToggleReadMore,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
