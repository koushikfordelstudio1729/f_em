import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/template_page/app/providers/template_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class FormTemplateHeader extends ConsumerWidget {
  final String title;
  final int currentStep;
  final int totalSteps;

  const FormTemplateHeader({
    super.key,
    required this.title,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(templatePageProvider);

    final templateViewModel = ref.watch(templatePageProvider.notifier);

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
            onPressed: () {
              if (currentStep == 1) {
                context.pop();
              } else {
                templateViewModel.goToPreviousStep();
              }
            },
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                B4Bold(
                  text: AppLocalizations.of(context)?.template_initiation ??
                      "Template Initiation",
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
