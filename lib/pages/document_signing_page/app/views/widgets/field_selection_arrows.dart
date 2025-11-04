import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class FieldSelectionArrows extends ConsumerWidget {
  final GlobalKey? arrowFieldKey;
  final bool hasWhiteBorder;

  const FieldSelectionArrows({
    super.key,
    this.arrowFieldKey,
    this.hasWhiteBorder = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final documentSigningState = ref.watch(documentSigningPageProvider);
    final documentSigningViewModel =
        ref.read(documentSigningPageProvider.notifier);

    return Container(
      key: arrowFieldKey,
      padding: const EdgeInsets.all(6),
      width: 86,
      height: 43,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: hasWhiteBorder ? AppColors.white : Colors.transparent,
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              documentSigningViewModel.goToPreviousField(ref);
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.brandNeutral100,
                borderRadius: BorderRadius.circular(4),
              ),
              height: 32,
              width: 32,
              padding: const EdgeInsets.all(6),
              child: SvgPicture.asset(
                AppIcons.upArrowIcon,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral600,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () {
              documentSigningViewModel.goToNextField(ref);
            },
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.brandNeutral100,
                borderRadius: BorderRadius.circular(4),
              ),
              height: 32,
              width: 32,
              padding: const EdgeInsets.all(6),
              child: SvgPicture.asset(
                AppIcons.downArrowIcon,
                colorFilter: const ColorFilter.mode(
                  AppColors.brandNeutral600,
                  BlendMode.srcIn,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
