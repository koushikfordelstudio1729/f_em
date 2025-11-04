import 'package:em_signer_flutter/commons/components/stepper_bar/app/views/widgets/stepper_header_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/header_widget.dart';
import 'package:em_signer_flutter/commons/components/stepper_bar/app/views/widgets/stepper_widget.dart';
import 'package:flutter/material.dart';

class AuthorizedSignatoryEnrolmentHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String title;
  final String headerText;

  const AuthorizedSignatoryEnrolmentHeader({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    this.headerText = "Authorized signatory enrolment",
    this.title = "Organisation details",
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        StepperHeaderWidget(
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
