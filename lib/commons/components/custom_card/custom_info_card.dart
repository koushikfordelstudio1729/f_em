import 'package:em_signer_flutter/commons/components/custom_card/custom_card_type.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';

class CustomInfoCard extends StatelessWidget {
  final List<InfoItem> items;
  final String iconAsset;
  final double iconSize;
  final bool? isSpaceBetween;

  const CustomInfoCard({
    super.key,
    required this.items,
    this.iconAsset = AppIcons.infoIcon,
    this.iconSize = 16,
    this.isSpaceBetween = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: AppColors.accentIndigo200.withOpacity(0.4),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: AppColors.accentIndigo200,
          width: 1.2,
          style: BorderStyle.solid,
        ),
      ),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: List.generate(items.length, (index) {
                final item = items[index];
                final isLast = index == items.length - 1;
                return Padding(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 8.0),
                  child: isSpaceBetween == true
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: B4Medium(
                                text: item.label,
                                color: AppColors.brandNeutral600,
                              ),
                            ),
                            Expanded(
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: B4Bold(
                                  text: item.value,
                                  color: AppColors.brandNeutral900,
                                  textAlign: TextAlign.right,
                                ),
                              ),
                            ),
                          ],
                        )
                      : Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            B4Medium(
                              text: '${item.label}:',
                              color: AppColors.brandNeutral600,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: B4Bold(
                                text: item.value,
                                color: AppColors.brandNeutral900,
                              ),
                            ),
                          ],
                        ),
                );
              }),
            ),
          ),
          if (iconAsset.isNotEmpty)
            SvgPicture.asset(
              iconAsset,
              width: iconSize,
              height: iconSize,
              colorFilter:
                  ColorFilter.mode(Colors.grey.shade600, BlendMode.srcIn),
            ),
        ],
      ),
    );
  }
}
