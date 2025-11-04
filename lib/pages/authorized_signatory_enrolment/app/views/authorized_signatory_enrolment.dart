import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/providers/authorized_signatory_di.dart';
import 'package:em_signer_flutter/pages/authorized_signatory_enrolment/app/views/widget/authorized_signatory_enrolment_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AuthorizedSignatoryEnrolment extends ConsumerWidget {
  const AuthorizedSignatoryEnrolment({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(authorizedSignatoryProvider);
    final viewModel = ref.read(authorizedSignatoryProvider.notifier);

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
              AuthorizedSignatoryEnrolmentHeader(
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
              state.currentFooter,
            ],
          ),
        ),
      ),
    );
  }
}
