import 'package:em_signer_flutter/commons/components/button/app/views/outline_button_widget.dart';
import 'package:em_signer_flutter/commons/components/button/app/views/solid_button_widget.dart';
import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/providers/organization_details_di.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_step1/dsc_for_organisation_bottomsheet.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_step2/dsc_for_organisation_step2_di.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/dsc_for_organisation_upload_file_step3/dsc_for_organisation_upload_file_step3_di.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DscForOrganisationFooter extends ConsumerWidget {
  const DscForOrganisationFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mainState = ref.watch(organizationDetailsProvider);
    final step2State = ref.watch(organizationDetailsStep2Provider);
    final viewModel = ref.read(organizationDetailsProvider.notifier);
    final step3ViewModel = ref.read(organizationDetailsStep3Provider.notifier);
    final step2ViewModel = ref.read(organizationDetailsStep2Provider.notifier);

    bool canProceed;

    if (mainState.currentStep == 2) {
      canProceed = step2State.isFormValid;
    } else if (mainState.currentStep == 3) {
      canProceed = step3ViewModel.isAllDataFilled(ref);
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
                          if (!mainState.showAdditionalOrganisationFields) {
                            viewModel.showAdditionalFormFields();
                          } else if (!mainState.showAddressField) {
                            viewModel.showAddressDetails();
                          } else if (mainState.currentStep == 2 &&
                              !step2State.showAdditionalFields) {
                            step2ViewModel.showAdditionalFields();
                          } else if (mainState.currentStep == 1 &&
                              mainState.showAddressField) {
                            openCustomBottomSheet(
                                context: context,
                                child: const DscForOrganisationBottomsheet());
                          } else if (mainState.currentStep == 2) {
                            viewModel.goToNextStep();
                          } else if (mainState.currentStep == 3) {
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
