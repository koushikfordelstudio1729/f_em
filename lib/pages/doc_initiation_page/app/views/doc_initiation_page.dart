import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/draft_envelope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/header_widget.dart';
import 'package:em_signer_flutter/commons/components/stepper_bar/app/views/widgets/stepper_widget.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/views/widgets/cta_widget.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:go_router/go_router.dart';

class DocInitiationPage extends ConsumerStatefulWidget {
  const DocInitiationPage({super.key});

  @override
  DocInitiationPageState createState() => DocInitiationPageState();
}

class DocInitiationPageState extends ConsumerState<DocInitiationPage> {
  bool _initialStepHandled = false;

  @override
  void initState() {
    super.initState();
    // Handle it in initState once
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleInitialStep();
    });
  }

  void _handleInitialStep() {
    if (_initialStepHandled) return;

    final queryParams = GoRouterState.of(context).uri.queryParameters;
    if (queryParams['initialStep'] == '3') {
      ref.read(docInitiationPageProvider.notifier).goToLastStep();
      _initialStepHandled = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(docInitiationPageProvider);
    final currentPage = state.pages[state.currentStep - 1];
    final globalEnvelopeState = ref.read(globalEnvelopeProvider);

    // final queryParams = GoRouterState.of(context).uri.queryParameters;
    // if (queryParams['initialStep'] == '3') {
    //   WidgetsBinding.instance.addPostFrameCallback((_) {
    //     ref.read(docInitiationPageProvider.notifier).goToLastStep();
    //   });
    // }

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

    bool willOpenSaveToDraft() {
      return state.currentStep == state.totalSteps &&
          globalEnvelopeState.envelope.documents != null &&
          globalEnvelopeState.envelope.documents!.isNotEmpty;
    }

    return PopScope(
      canPop: !willOpenSaveToDraft(),
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        if (willOpenSaveToDraft()) {
          print('Opening draft envelope from back navigation');
          openCustomBottomSheet(context: context, child: const DraftEnvelope());
          return;
        }

        ref.invalidate(docInitiationPageProvider);
        ref.invalidate(globalEnvelopeProvider);
        ref.invalidate(signatureProvider);
        ref.invalidate(userSignatureProvider);
        ref.invalidate(pdfViewerProvider);
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                children: [
                  HeaderWidget(
                    title: currentPage.title,
                    currentStep: state.currentStep,
                    totalSteps: state.totalSteps,
                  ),
                  const SizedBox(height: 8),
                  StepperWidget(
                    progressValue: state.currentStep / state.totalSteps,
                  ),
                  currentPage.widget,
                  const CtaWidget(),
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
