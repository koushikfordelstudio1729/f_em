import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/providers/dsc_kyc_foreign_organisation_di.dart';
import 'package:em_signer_flutter/pages/dsc_kyc_foreign_organisation/app/views/widgets/dsc_kyc_foreign_organisation_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DscKycForeignOrganisationStep extends ConsumerWidget {
  const DscKycForeignOrganisationStep({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dscKycForeignOrganisationProvider);
    final viewModel = ref.watch(dscKycForeignOrganisationProvider.notifier);

    return PopScope(
      canPop: state.currentStep == 1,
      onPopInvoked: (didPop) {
        if (!didPop && state.currentStep > 1) {
          viewModel.resetToStepOne();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              DscKycForeignOrganisationHeader(
                currentStep: state.currentStep,
                totalSteps: state.totalSteps,
                title: state.currentTitle,
              ),
              const SizedBox(height: 24),
              Expanded(
                child: SingleChildScrollView(
                  child: state.currentPage,
                ),
              ),
              state.currentFooter(context, state, viewModel),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
