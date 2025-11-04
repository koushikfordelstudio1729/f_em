import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/providers/walkthrough_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DocumentPreviewWalkthrough extends ConsumerWidget {
  final double width;
  final String title;
  final String description;
  final VoidCallback onNext;
  final String pageKey;
  final String skipText;

  const DocumentPreviewWalkthrough({
    super.key,
    this.width = 256.0,
    required this.title,
    required this.description,
    required this.onNext,
    required this.pageKey,
    this.skipText = 'Next',
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int getStep() {
      final currentStep = ref.watch(walkthroughViewModelProvider).maybeWhen(
            data: (entity) => entity.currentStep,
            orElse: () => 0,
          );
      return currentStep + 1;
    }

    return Container(
      width: width,
      padding: const EdgeInsets.only(top: 12, right: 12, left: 12, bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.brandSecondary50,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, // Aligns text to the left
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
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
          const SizedBox(height: 4),
          B4Regular(text: description, color: AppColors.brandNeutral600),
          const SizedBox(height: 9),
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 4, 0, 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                B4Medium(text: '${getStep()}/4'),
                GestureDetector(
                  onTap: onNext,
                  child: B4Medium(
                    text: skipText,
                    color: AppColors.brandSecondary500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
