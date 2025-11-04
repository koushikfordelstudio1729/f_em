import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/header_widget.dart';
import 'package:em_signer_flutter/commons/components/stepper_bar/app/views/widgets/stepper_widget.dart';
import 'package:flutter/material.dart';

class DscForeignApplicantHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String title;
  final String headerText;

  const DscForeignApplicantHeader({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.headerText = "DSC for foreign individual",
    this.title = "Applicant details",
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        HeaderWidget(
          headerText: headerText,
          title: title,
          currentStep: currentStep,
          totalSteps: totalSteps,
        ),
        StepperWidget(progressValue: currentStep / totalSteps),
      ],
    );
  }
}
