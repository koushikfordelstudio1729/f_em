import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/draft_envelope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class HeaderWidget extends ConsumerWidget {
  final String? headerText;
  final String title;
  final int currentStep;
  final int totalSteps;

  const HeaderWidget({
    super.key,
    this.headerText,
    required this.title,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(docInitiationPageProvider);
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);

    return Container(
      height: 64.0,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              if (currentStep == totalSteps &&
                  globalEnvelopeState.envelope.documents != null &&
                  globalEnvelopeState.envelope.documents!.isNotEmpty) {
                print('Opening draft envelope from header navigation');
                openCustomBottomSheet(
                    context: context, child: const DraftEnvelope());
                return;
              }
              if (currentStep == 1) {
                context.pop();
              } else {
                ref.read(docInitiationPageProvider.notifier).goToPreviousStep();
              }
            },
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.only(right: 16, left: 16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                headerText != null
                    ? Center(
                        child: B4Bold(
                          text: headerText!,
                          color: AppColors.brandNeutral500,
                        ),
                      )
                    : Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            B4Bold(
                              text: AppLocalizations.of(context)
                                      ?.create_an_envelope ??
                                  "Create an envelope",
                              color: AppColors.brandNeutral500,
                            ),
                            headerText != null
                                ? H4Medium(text: title)
                                : const SizedBox(),
                          ],
                        ),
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
