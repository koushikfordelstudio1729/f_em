import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../../commons/components/text/app/views/custom_text_library.dart';
import '../../../../../../commons/components/walkthrough/app/providers/walkthrough_provider.dart';
import '../../../../../../commons/constants/app_colors.dart';
import '../../../../../../commons/constants/app_icons.dart';

class NeedYourSignatureDocumentWalkthrough extends ConsumerWidget {
  final double width;
  final String title;
  final String description;
  final VoidCallback onNext;
  final String pageKey;
  final String skipText;
  final String icon;

  const NeedYourSignatureDocumentWalkthrough({
    super.key,
    this.width = 256.0,
    required this.title,
    required this.description,
    required this.onNext,
    required this.pageKey,
    required this.icon,
    this.skipText = 'Next',
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int _getStep() {
      final currentStep = ref.watch(walkthroughViewModelProvider).maybeWhen(
            data: (entity) => entity.currentStep,
            orElse: () => 0,
          );
      return currentStep + 1;
    }

    return Container(
        width: width,
        padding:
            const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.brandSecondary50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if(icon.isNotEmpty)
                Image.asset(icon, width: 100, height: 30,),
                H4Bold(text: title),
                GestureDetector(
                  onTap: () {
                    ref
                        .read(walkthroughViewModelProvider.notifier)
                        .completeWalkthrough(pageKey);
                  },
                  child: SvgPicture.asset(
                    AppIcons.closeIcon,
                    width: 20,
                    height: 20,
                  ),
                )
              ],
            ),
            const SizedBox(
              height: 4,
            ),
            B4Regular(
              text: description,
              color: AppColors.brandNeutral600,
            ),
            const SizedBox(
              height: 8,
            ),
            Row(
              mainAxisAlignment:
                  MainAxisAlignment.end, // Aligns text to the lef
              children: [
                // B4Medium(text: '${_getStep()}/4'),
                GestureDetector(
                  onTap: onNext,
                  child: B4Medium(
                    text: skipText,
                    color: AppColors.brandSecondary500,
                  ),
                ),
              ],
            ),
          ],
        ));
  }
}
