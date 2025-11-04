import 'package:em_signer_flutter/pages/dsc_for_organisation/app/providers/organization_details_di.dart';
import 'package:em_signer_flutter/pages/dsc_for_organisation/app/views/widget/dsc_for_organisation_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DscForOrganisation extends ConsumerWidget {
  const DscForOrganisation({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(organizationDetailsProvider);
    final viewModel = ref.watch(organizationDetailsProvider.notifier);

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
              DscForOrganisationHeader(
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
              state.currentFooter(context, state, ref),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }

  
}
