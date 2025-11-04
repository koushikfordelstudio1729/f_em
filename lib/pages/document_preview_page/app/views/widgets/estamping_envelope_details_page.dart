import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_footer_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_header_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_stepper_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';

class EstampingEnvelopeDetailsPage extends ConsumerWidget {
  const EstampingEnvelopeDetailsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final currentStep = globalEnvelopeState.estampingDetailsCurrentStep;
    final totalSteps = globalEnvelopeState.estampingDetailsTotalSteps;

    final currentPage = globalEnvelopeState.estampingDetailsPages[
        globalEnvelopeState.estampingDetailsCurrentStep - 1];

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: [
            EstampingEnvelopeDetailsHeaderWidget(
              title: currentPage.title,
              currentStep: currentStep,
              totalSteps: totalSteps,
            ),
            const SizedBox(height: 11.5),
            const EstampingEnvelopeDetailsStepperWidget(),
            const SizedBox(height: 24),
            Expanded(child: currentPage.widget),
            EstampingEnvelopeDetailsFooterWidget(
                currentStep: currentStep, totalSteps: totalSteps),
          ],
        ),
      ),
    );
  }
}
