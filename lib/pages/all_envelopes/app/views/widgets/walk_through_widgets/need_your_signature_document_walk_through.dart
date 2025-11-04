import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../commons/components/walkthrough/app/providers/walkthrough_provider.dart';
import '../../../../../../commons/constants/app_colors.dart';

class NeedYourSignatureDocumentWalkThrough extends ConsumerWidget {
  final double width;
  final String title;
  final String description;
  final VoidCallback onNext;
  final String pageKey;
  final String skipText;
  final String icon;

  const NeedYourSignatureDocumentWalkThrough({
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
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.brandSecondary50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            H4Bold(text: title),
            const SizedBox(height: 16,),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if(icon.isNotEmpty)
                Image.asset(icon, width: 110, height: 60,),
                const SizedBox(width: 12,),
                Expanded(child: B4Regular(text: description)),

              ],),

              const SizedBox(height: 16,),
              Align(
                alignment: Alignment.bottomRight,
                child: GestureDetector(
                  onTap: onNext,
                  child: B4Medium(
                    text: skipText,
                    color: AppColors.brandSecondary500,
                  ),
                ),
              )
                
              
          ],
        ),

    );
  }
}
