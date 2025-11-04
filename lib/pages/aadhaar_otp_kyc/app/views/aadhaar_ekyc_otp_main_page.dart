import 'package:em_signer_flutter/commons/components/footer/footer.dart';
import 'package:em_signer_flutter/commons/components/video_verification/video_recording_flow.dart';
import 'package:em_signer_flutter/commons/components/video_verification_instruction/video_verification_instruction_footer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/aadhaar_otp_kyc_provider.dart';

class AadhaarEkycOtpMainPage extends ConsumerStatefulWidget {
  const AadhaarEkycOtpMainPage({super.key});

  @override
  AadhaarEkycOtpMainPageState createState() => AadhaarEkycOtpMainPageState();
}

class AadhaarEkycOtpMainPageState
    extends ConsumerState<AadhaarEkycOtpMainPage> {
  @override
  Widget build(BuildContext context) {
    final state = ref.watch(aadhaarOtpKycProvider);
    final viewModel = ref.read(aadhaarOtpKycProvider.notifier);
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
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(child: 
                currentPage.widget
              ),
              if (state.currentStep == 5) ...[
                VideoVerificationFooter(onVideoSubmit: viewModel.onVideoSubmit),
                const SizedBox(height: 8),
                const FooterWidget(),
                const SizedBox(height: 8),
              ]
            ],
          ),
        ),
      ),
    );
  }
}
