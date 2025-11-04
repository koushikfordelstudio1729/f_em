import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/providers/dsc_kyc_foreign_organisation_di.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step1/dsc_kyc_foreign_organisation_step1_di.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_step2/dsc_kyc_foreign_organisation_step2_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DscKycForeignOrganisationFooter extends ConsumerWidget {
  const DscKycForeignOrganisationFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rootViewModel = ref.watch(dscKycForeignOrganisationProvider.notifier);
    final rootState = ref.watch(dscKycForeignOrganisationProvider);
    final step1State = ref.watch(dscKycForeignOrganisationStep1Provider);
    final step1ViewModel =
        ref.watch(dscKycForeignOrganisationStep1Provider.notifier);
    final step2State = ref.watch(dscKycForeignOrganisationStep2Provider);

    bool isFormValid = false;

    // Determine validation based on current step
    if (rootState.currentStep == 1) {
      isFormValid = step1State.showForm
          ? step1ViewModel.isCompleteFormValid
          : step1ViewModel.isInitialFormValid;
    } else if (rootState.currentStep == 2) {
      // For step 2, check if all documents are uploaded
      isFormValid = step2State.allDocumentsUploaded;
    }

    const buttonLabel = "Proceed";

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
                child: SolidButtonWidget(
                  label: buttonLabel,
                  onPressed: isFormValid
                      ? () {
                          if (rootState.currentStep == 1 &&
                              !step1State.showForm) {
                            step1ViewModel.showForm();
                          } else if (rootState.currentStep == 1 &&
                              step1State.showForm) {
                            rootViewModel.goToNextStep();
                          } else if (rootState.currentStep == 2) {
                            rootViewModel.goToNextStep();
                          }
                        }
                      : null,
                  isEnabled: isFormValid,
                  isLoading: false,
                  backgroundColor: isFormValid
                      ? AppColors.brandPrimary600
                      : AppColors.brandNeutral300,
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
