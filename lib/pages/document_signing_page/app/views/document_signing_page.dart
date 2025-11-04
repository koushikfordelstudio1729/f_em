import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/providers/walkthrough_provider.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/views/walkthrough_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/providers/document_signing_page_provider.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/document_signing_footer.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/document_signing_header_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/field_selection_arrows.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/field_selection_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/signing_document_viewer.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/signing_document_walkthrough.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';

class DocumentSigningPage extends ConsumerStatefulWidget {
  final String workflowId;
  final String templateId;

  const DocumentSigningPage({
    super.key,
    required this.workflowId,
    this.templateId = '1',
  });

  @override
  ConsumerState<DocumentSigningPage> createState() =>
      _DocumentSigningPageState();
}

class _DocumentSigningPageState extends ConsumerState<DocumentSigningPage> {
  final TransformationController _transformationController =
      TransformationController();
  final GlobalKey _signingDocumentKey = GlobalKey();
  final GlobalKey _arrowFieldKey = GlobalKey();
  final ValueNotifier<bool> _scrollEnabled = ValueNotifier(true);
  int _pointerCount = 0;

  void _handlePointerDown(PointerDownEvent event) {
    _pointerCount++;
    if (_pointerCount >= 2) {
      _scrollEnabled.value = false;
    }
  }

  void _handlePointerUp(PointerUpEvent event) {
    _pointerCount = (_pointerCount - 1).clamp(0, double.infinity).toInt();
    if (_pointerCount < 2) {
      _scrollEnabled.value = true;
    }
  }

  @override
  void initState() {
    super.initState();
    _transformationController.addListener(_onTransformationChange);
    Future.microtask(() {
      if (!mounted) return; // Prevent operations if the widget is disposed
      final viewmodel = ref.read(documentSigningPageProvider.notifier);
      viewmodel.initialize(
        int.parse(widget.workflowId),
        int.parse(widget.templateId),
        ref: ref,
        context: context,
      );
    });
  }

  void _onTransformationChange() {
    setState(() {});
  }

  @override
  void dispose() {
    super.dispose();
    _transformationController.removeListener(_onTransformationChange);
    _transformationController.dispose();
  }

  @override
  Widget build(BuildContext context) {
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

    final documentSigningState = ref.watch(documentSigningPageProvider);

    if (documentSigningState.isInitializing) {
      return const Scaffold(
        body: Center(
          child: BackdropLoader(),
        ),
      );
    }

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        ref.invalidate(documentSigningPageProvider);
        ref.invalidate(signatureProvider);
        ref.invalidate(userSignatureProvider);
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Listener(
            onPointerDown: _handlePointerDown,
            onPointerUp: _handlePointerUp,
            child: Stack(
              children: [
                Column(
                  children: [
                    const DocumentSigningHeaderWidget(),
                    Expanded(
                      child: InteractiveViewer(
                        transformationController: _transformationController,
                        minScale: 0.5,
                        maxScale: 5.0,
                        onInteractionStart: (ScaleStartDetails details) {
                          _scrollEnabled.value = false;
                        },
                        onInteractionEnd: (ScaleEndDetails details) {
                          if (_pointerCount < 2) {
                            _scrollEnabled.value = true;
                          }
                        },
                        child: Container(
                          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                          child: KeyedSubtree(
                            key: _signingDocumentKey,
                            child: SigningDocumentViewer(
                              transformationController:
                                  _transformationController,
                              scrollEnabled: _scrollEnabled,
                            ),
                          ),
                        ),
                      ),
                    ),
                    FieldSelectionWidget(arrowFieldKey: _arrowFieldKey),
                    DocumentSigningFooter(
                        workFlowId: int.parse(widget.workflowId)),
                  ],
                ),
                WalkthroughWidget(
                  highlightedKeys: [_arrowFieldKey],
                  highlightedWidgets: const [
                    FieldSelectionArrows(hasWhiteBorder: true),
                  ],
                  customWalkthroughWidgets: [
                    SigningDocumentWalkthrough(onSkip: () {
                      ref
                          .read(walkthroughViewModelProvider.notifier)
                          .completeWalkthrough('documentSigningPage');
                    }),
                  ],
                  pageKey: 'documentSigningPage',
                  isAbove: const [true],
                  triangleColor: const Color(0xFFFFF6F1),
                  customWalkthroughWidgetWidth: 256.0,
                  isMultiStep: false,
                  positionAlignment: const [PositionAlignment.end],
                  pointerAlignment: const [PositionAlignment.end],
                ),
                if (documentSigningState.isLoading) const BackdropLoader(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
