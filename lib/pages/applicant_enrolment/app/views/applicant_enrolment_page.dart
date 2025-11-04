import 'package:em_signer_flutter/pages/applicant_enrolment/app/providers/applicant_enrolment_provider.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_info_step1/applicant_enrolment_info_step1.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_setup_step3/applicant_enrolment_setup_step3.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_verify_step4/applicant_enrolment_verify_step4.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/applicant_enrolment_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'applicant_enrolment_upload_step2/applicant_enrolment_upload_step2.dart';

class ApplicantEnrolmentPage extends ConsumerWidget {
  const ApplicantEnrolmentPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(applicantEnrolmentProvider);
    final viewModel = ref.read(applicantEnrolmentProvider.notifier);

    Widget getStepWidget(int step) {
      switch (step) {
        case 1:
          return ApplicantEnrolmentInfoStep1(
            onCancel: () {
              viewModel.reset();
              Navigator.of(context).pop();
            },
            onProceed: viewModel.goToNextStep,
          );
        case 2:
          return ApplicantEnrolmentUploadStep2(
            onCancel: viewModel.goToPreviousStep,
            onProceed: viewModel.goToNextStep,
          );
        case 3:
          return ApplicantEnrolmentSetupStep3(
            onCancel: viewModel.goToPreviousStep,
            onProceed: viewModel.goToNextStep,
          );
        case 4:
          return const ApplicantEnrolmentVerifyStep4();
        default:
          return const SizedBox.shrink();
      }
    }

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            ApplicantEnrolmentHeader(
              currentStep: state.currentStep,
              totalSteps: 4,
              title: _getStepTitle(state.currentStep),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: getStepWidget(state.currentStep),
            ),
          ],
        ),
      ),
    );
  }

  String _getStepTitle(int step) {
    switch (step) {
      case 1:
        return "Applicant information";
      case 2:
        return "Document upload";
      case 3:
        return "Setup credentials";
      case 4:
        return "Email verification";
      default:
        return "Applicant information";
    }
  }
}
