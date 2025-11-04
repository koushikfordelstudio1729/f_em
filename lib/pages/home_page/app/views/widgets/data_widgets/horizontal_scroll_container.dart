import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class HorizontalScrollContainer extends StatelessWidget {
  final String heading;
  final List<dynamic> dataList;
  final VoidCallback onSeeAllPressed;
  final Widget Function(dynamic) itemBuilder;
  final bool showBadge;
  final int badgeCount;
  final double widgetHeight;
  final bool showSeeAllCta;

  const HorizontalScrollContainer(
      {super.key,
      required this.heading,
      required this.dataList,
      required this.onSeeAllPressed,
      required this.itemBuilder,
      this.showBadge = true,
      this.badgeCount = 0,
      required this.widgetHeight,
      this.showSeeAllCta = true});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12.0, left: 16.0, right: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  B2Bold(text: heading),
                  const SizedBox(width: 8),
                  if (showBadge)
                    DecoratedBox(
                      decoration: const BoxDecoration(
                        color: AppColors.accentPurple100,
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        child: B4Regular(
                          text:
                              '${badgeCount} ${AppLocalizations.of(context)?.new_keyword ?? "new"}',
                          color: AppColors.accentPurple800,
                        ),
                      ),
                    ),
                ],
              ),
              if (showSeeAllCta)
                GestureDetector(
                  onTap: onSeeAllPressed,
                  child: SizedBox(
                    height: 32.0,
                    child: Row(
                      children: [
                        B4Medium(
                          text: AppLocalizations.of(context)?.see_all ??
                              'See All',
                          color: AppColors.brandSecondary500,
                        ),
                        const SizedBox(width: 4),
                        SvgPicture.asset(
                          AppIcons.rightArrowIcon,
                          width: 16,
                          height: 16,
                          colorFilter: const ColorFilter.mode(
                            AppColors.brandSecondary500,
                            BlendMode.srcIn,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        SizedBox(
          height: widgetHeight,
          child: ListView.separated(
            padding: const EdgeInsets.only(
                top: 8.0, bottom: 12.0, left: 16.0, right: 16.0),
            scrollDirection: Axis.horizontal,
            itemCount: dataList.length,
            separatorBuilder: (context, index) => const SizedBox(width: 20),
            itemBuilder: (context, index) {
              return itemBuilder(dataList[index]);
            },
          ),
        ),
      ],
    );
  }
}
