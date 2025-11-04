import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class StepperHeaderWidget extends StatelessWidget {
  final String? headerText;
  final String title;
  final int currentStep;
  final int totalSteps;
  final VoidCallback? onBackTap;
  final bool showSteps;

  const StepperHeaderWidget({
    super.key,
    this.headerText,
    required this.title,
    required this.currentStep,
    required this.totalSteps,
    this.onBackTap,
    this.showSteps = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64.0,
      color: Colors.white,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          /// Back Button
          GestureDetector(
            onTap: onBackTap ?? () => Navigator.of(context).pop(),
            child: Container(
              color: Colors.transparent,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SvgPicture.asset(
                AppIcons.leftArrowIcon,
                width: 24,
                height: 24,
              ),
            ),
          ),

          /// Title and Optional Header
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (headerText != null)
                  B4Bold(
                    text: headerText!,
                    color: AppColors.brandNeutral500,
                  ),
                H4Medium(text: title),
              ],
            ),
          ),

          /// Step Counter
          if (showSteps)
            Container(
              margin: const EdgeInsets.only(right: 16.0),
              height: 20,
              child: Row(
                children: [
                  B3Bold(text: currentStep.toString()),
                  B4Bold(
                    text: '/$totalSteps',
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
