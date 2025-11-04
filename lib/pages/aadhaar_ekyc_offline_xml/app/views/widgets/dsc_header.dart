import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/providers/aadhar_ekyc_offline_xml_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class DscHeader extends ConsumerWidget {
  final String? headerText;
  final String title;
  final int currentStep;
  final int totalSteps;

  const DscHeader({
    super.key,
    this.headerText,
    required this.title,
    required this.currentStep,
    required this.totalSteps,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(aadharEkycOfflineXmlProvider);

    return Container(
      height: 64.0,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: () {
              if (currentStep == 1) {
                context.pop();
              } else {
                ref
                    .read(aadharEkycOfflineXmlProvider.notifier)
                    .goToPreviousStep();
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
                              text: "DSC for individual",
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
