import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';

class NoMatchingResultScreen extends ConsumerWidget {
  const NoMatchingResultScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(
          AppImages.noMatchingEnvelopes,
          height: 125,
        ),
        const SizedBox(height: 16),
        H4Medium(
          text: 'No matching envelopes found ',
          color: AppColors.brandNeutral900,
        ),
        const SizedBox(height: 4),
        B3Medium(
          text: 'Try refining your search ',
          color: AppColors.brandNeutral600,
        ),
      ],
    );
  }
}
