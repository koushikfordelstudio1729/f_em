import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/providers/authorized_signatory_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step2/authorized_signatory_enrolment_step2_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_step3/authorized_signatory_enrolment_step3_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/authorized_signatory_enrolment_upload_file_step4/authorized_signatory_enrolment_upload_file_step4_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/widget/authorized_signatory_enrolment_bottomsheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AuthorizedSignatoryEnrolmentFooter extends ConsumerWidget {
  const AuthorizedSignatoryEnrolmentFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mainState = ref.watch(authorizedSignatoryProvider);
    final viewModel = ref.read(authorizedSignatoryProvider.notifier);

    final step2State = ref.watch(authorizedDetailsStep2Provider);
    final step3State = ref.watch(authorizedSignatoryEnrolmentStep3Provider);
    final step4State =
        ref.watch(authorizedSignatoryEnrolmentUploadFileStep4Provider);

    bool canProceed;

    if (mainState.currentStep == 2) {
      canProceed = step2State.isFormValid;
    } else if (mainState.currentStep == 3) {
      canProceed = step3State.isFormValid;
    } else if (mainState.currentStep == 4) {
      canProceed = step4State.isFormValid;
    } else {
      canProceed = mainState.isFormValid;
    }

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Center(
            child: Text(
              "Section 71 of IT Act stipulates that if anyone makes a misrepresentation or suppresses any material fact from the CCA or CA for obtaining any DSC such person shall be punishable with imprisonment up to 2 years or with fine up to one lakh rupees or with both.",
              style: TextStyle(
                fontSize: 14,
                color: AppColors.brandNeutral600,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButtonWidget(
                  label: "Cancel",
                  onPressed: () {
                    if (mainState.currentStep == 1) {
                      context.pop();
                    } else {
                      viewModel.resetToStepOne();
                    }
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SolidButtonWidget(
                  label: "Proceed",
                  onPressed: canProceed
                      ? () {
                          if (mainState.currentStep == 2) {
                            if (!step2State.showAdditionalFields) {
                              ref
                                  .read(authorizedDetailsStep2Provider.notifier)
                                  .showAdditionalFields();
                            } else {
                              viewModel.goToNextStep();
                            }
                          } else if (mainState.currentStep == 3) {
                            viewModel.goToNextStep();
                          } else if (mainState.currentStep == 4) {
                            viewModel.goToNextStep();
                          } else if (!mainState
                              .showAdditionalOrganisationFields) {
                            viewModel.showAdditionalFormFields();
                          } else if (mainState.currentStep == 1) {
                            openCustomBottomSheet(
                                context: context,
                                child:
                                    const AuthorizedSignatoryEnrolmentBottomsheet());
                          } else {
                            viewModel.goToNextStep();
                          }
                        }
                      : null,
                  isEnabled: canProceed,
                  isLoading: mainState.isLoading,
                  backgroundColor: AppColors.brandPrimary600,
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 12),
        const FooterWidget(),
        const SizedBox(height: 16),
      ],
    );
  }
}
