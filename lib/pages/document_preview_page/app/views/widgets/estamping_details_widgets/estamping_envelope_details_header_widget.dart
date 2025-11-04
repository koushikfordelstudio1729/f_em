import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class EstampingEnvelopeDetailsHeaderWidget extends ConsumerWidget {
  final String title;
  final int currentStep;
  final int totalSteps;

  const EstampingEnvelopeDetailsHeaderWidget({
    super.key,
    required this.title,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(docInitiationPageProvider);
    final globalEnvelopeViewModel = ref.watch(globalEnvelopeProvider.notifier);

    return Container(
      height: 64.0,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          IconButton(
            padding: EdgeInsets.zero,
            icon: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
            onPressed: currentStep == 1
                ? () {
                    context.pop();
                  }
                : () {
                    globalEnvelopeViewModel.goToPreviousEstampingDetailsPage();
                  },
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                B4Medium(
                  text: AppLocalizations.of(context)?.estamping ?? 'eStamping',
                  color: AppColors.brandNeutral500,
                ),
                H4Medium(text: title),
              ],
            ),
          ),
          Container(
            margin: const EdgeInsets.only(right: 16.0),
            height: 20,
            width: 22,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                B3Bold(
                  text: currentStep.toString(),
                ),
                B4Bold(
                  text: '/${totalSteps.toString()}',
                  color: AppColors.brandNeutral500,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
