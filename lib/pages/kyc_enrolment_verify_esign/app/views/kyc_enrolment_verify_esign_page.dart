import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/kyc_enrolment_verify_esign/app/providers/kyc_enrolment_verify_esign_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class KycEnrolmentVerifyEsignPage extends ConsumerWidget {
  const KycEnrolmentVerifyEsignPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(kycEnrolmentVerifyEsignProvider);
    final viewModel = ref.read(kycEnrolmentVerifyEsignProvider.notifier);
    final currentPage = state.pages[state.currentStep - 1];

    return PopScope(
      canPop: state.currentStep == 1,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && state.currentStep > 1) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            viewModel.goToPreviousStep();
          });
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Stack(
          children: [
            currentPage.widget,
            if (state.isLoading) const BackdropLoader(),
          ],
        ),
      ),
    );
  }
}
