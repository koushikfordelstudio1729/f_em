import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/providers/applicant_enrolment_provider.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/applicant_enrolment_setup_step3/applicant_enrolment_step3_di.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/applicant_enrolment_footer_widget.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/applicant_enrolment_info_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/applicant_info_card_widget.dart';
import 'package:em_signer_flutter/pages/applicant_enrolment/app/views/widgets/credentials_form_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ApplicantEnrolmentSetupStep3 extends ConsumerWidget {
  final VoidCallback onCancel;
  final VoidCallback onProceed;

  const ApplicantEnrolmentSetupStep3({
    super.key,
    required this.onCancel,
    required this.onProceed,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step3State = ref.watch(applicantEnrolmentStep3Provider);
    final step3ViewModel = ref.read(applicantEnrolmentStep3Provider.notifier);
    final generalState = ref.watch(applicantEnrolmentProvider);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 24),
                    B1Medium(
                      text: 'Applicant information',
                      color: AppColors.brandNeutral900,
                    ),
                    const SizedBox(height: 16),

                    // Applicant Info Card
                    ApplicantInfoCardWidget(
                      name: generalState.fullName.isNotEmpty
                          ? generalState.fullName
                          : 'Not provided',
                      email: generalState.emailId.isNotEmpty
                          ? generalState.emailId
                          : 'Not provided',
                      mobile: generalState.mobileNumber.isNotEmpty
                          ? '+91 ${generalState.mobileNumber}'
                          : 'Not provided',
                      onTap: () => openCustomBottomSheet(
                        context: context,
                        child: const ApplicantEnrolmentInfoBottomSheet(),
                      ),
                    ),
                    const SizedBox(height: 32),

                    // Credentials Form
                    CredentialsFormWidget(
                      username: step3State.username,
                      pin: step3State.pin,
                      confirmPin: step3State.confirmPin,
                      obscurePin: step3State.obscurePin,
                      obscureConfirmPin: step3State.obscureConfirmPin,
                      pinErrorMessage: step3State.pinMismatchError,
                      onUsernameChanged: step3ViewModel.setUsername,
                      onPinDigitChanged: step3ViewModel.setPinAtIndex,
                      onConfirmPinDigitChanged:
                          step3ViewModel.setConfirmPinAtIndex,
                      onTogglePinVisibility: step3ViewModel.togglePinVisibility,
                      onToggleConfirmPinVisibility:
                          step3ViewModel.toggleConfirmPinVisibility,
                      getPinDigitAt: step3ViewModel.getPinDigitAt,
                      getConfirmPinDigitAt: step3ViewModel.getConfirmPinDigitAt,
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Footer with Proceed/Cancel
            ApplicantEnrolmentFooterWidget(
              onCancel: onCancel,
              onProceed: onProceed,
              isProceedEnabled: step3State.isStep3Valid,
            ),
          ],
        ),
      ),
    );
  }
}
