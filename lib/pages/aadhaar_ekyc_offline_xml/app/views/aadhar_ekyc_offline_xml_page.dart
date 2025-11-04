import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/providers/aadhar_ekyc_offline_xml_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/dsc_cta_widget.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/dsc_header.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/mobile_verification/mobile_verification_provider.dart';
import 'package:em_signer_flutter/pages/aadhaar_ekyc_offline_xml/app/views/widgets/setup_credentials/setup_credentials_provider.dart';
import 'package:em_signer_flutter/commons/components/stepper_bar/app/views/widgets/stepper_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AadharEkycOfflineXmlPage extends ConsumerStatefulWidget {
  const AadharEkycOfflineXmlPage({super.key});

  @override
  AadharEkycOfflineXmlPageState createState() =>
      AadharEkycOfflineXmlPageState();
}

class AadharEkycOfflineXmlPageState
    extends ConsumerState<AadharEkycOfflineXmlPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(aadharEkycOfflineXmlProvider);
    final currentPage = state.pages[state.currentStep - 1];
    // Watch connectivity state
    final isConnected = ref.watch(connectivityNotifierProvider);

    // Respond to connectivity changes
    if (!isConnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationServiceProvider).showOfflineMessage(
          context,
          onRetry: () {
            print('Retrying connection...');
          },
        );
      });
    }

    return PopScope(
      canPop: ref.watch(aadharEkycOfflineXmlProvider).currentStep == 1,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        final currentStep = ref.read(aadharEkycOfflineXmlProvider).currentStep;

        if (currentStep == 1) {
          // Safe to invalidate immediately for this case
          ref.invalidate(setupCredentialsProvider);
          ref.invalidate(mobileVerificationProvider);
        } else {
          // Defer state modification to avoid modifying during build cycle
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.read(aadharEkycOfflineXmlProvider.notifier).goToPreviousStep();
          });
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  DscHeader(
                    title: currentPage.title,
                    currentStep: state.currentStep,
                    totalSteps: state.totalSteps,
                  ),
                  const SizedBox(height: 8),
                  StepperWidget(
                    progressValue: state.currentStep / state.totalSteps,
                  ),
                  currentPage.widget,
                  const DscCtaWidget(),
                ],
              ),
              if (state.isLoading) const BackdropLoader(),
            ],
          ),
        ),
      ),
    );
  }
}
