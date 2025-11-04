import 'package:em_signer_flutter/commons/components/stepper_bar/app/views/widgets/stepper_header_widget.dart';
import 'package:em_signer_flutter/commons/components/stepper_bar/app/views/widgets/stepper_widget.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/providers/dsc_kyc_foreign_individual_provider.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_individual/app/views/dsc_foreign_applicant_address_info/buy_dsc_foreign_address_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DscKycForeignIndividualPage extends ConsumerStatefulWidget {
  const DscKycForeignIndividualPage({super.key});

  @override
  DscKycForeignIndividualState createState() => DscKycForeignIndividualState();
}

class DscKycForeignIndividualState
    extends ConsumerState<DscKycForeignIndividualPage> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(dscKycForeignIndividualProvider);
    final viewModel = ref.read(dscKycForeignIndividualProvider.notifier);
    final currentPage = state.pages[state.currentStep - 1];

    return PopScope(
      canPop: ref.watch(dscKycForeignIndividualProvider).currentStep == 1,
      onPopInvokedWithResult: (didPop, result) {
        if (state.currentStep == 1) {
          // Safe to invalidate immediately for this case
          ref.invalidate(dscKycForeignIndividualProvider);
          ref.invalidate(buyDscForeignAddressProvider);
        } else {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            viewModel.goToPreviousStep();
          });
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              if (state.currentStep > 1) ...[
                StepperHeaderWidget(
                  title: currentPage.title,
                  headerText: 'DSC for foreign individual',
                  currentStep:
                      state.currentStep - 1, // First step don't have a header
                  totalSteps: state.totalSteps - 1,
                  onBackTap: viewModel.goToPreviousStep,
                ),
                StepperWidget(
                  progressValue: (state.currentStep - 1) / (state.totalSteps - 1),
                ),
              ],
              Expanded(child: currentPage.widget),
            ],
          ),
        ),
      ),
    );
  }
}