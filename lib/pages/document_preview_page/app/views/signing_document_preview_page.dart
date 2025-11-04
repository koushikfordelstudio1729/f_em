import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/providers/walkthrough_provider.dart';
import 'package:em_signer_flutter/commons/components/walkthrough/app/views/walkthrough_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/document_preview_pdf.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/document_preview_walkthrough.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/document_selection_button_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/draft_envelope.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/edit_envelope_button_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/participant_selection_button.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/signing_document_footer.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/signing_document_header_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/signing_document_sub_header_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/signing_options_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SigningDocumentPreviewPage extends ConsumerStatefulWidget {
  const SigningDocumentPreviewPage({super.key});

  @override
  ConsumerState<SigningDocumentPreviewPage> createState() =>
      _SigningDocumentPreviewPageState();
}

class _SigningDocumentPreviewPageState
    extends ConsumerState<SigningDocumentPreviewPage> {
  @override
  void initState() {
    super.initState();
    _transformationController.addListener(_onTransformationChange);
  }

  final GlobalKey _documentPreviewPageKey = GlobalKey();
  final TransformationController _transformationController =
      TransformationController();
  final GlobalKey _editButtonKey = GlobalKey();
  final GlobalKey _documentSelectionKey = GlobalKey();
  final GlobalKey _participantSelectionKey = GlobalKey();
  final GlobalKey _signingOptionsKey = GlobalKey();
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
  void dispose() {
    _transformationController.removeListener(_onTransformationChange);
    _transformationController.dispose();
    super.dispose();
  }

  void _onTransformationChange() {
    setState(() {});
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

    final globalEnvelope = ref.watch(globalEnvelopeProvider);
    final previewState = ref.watch(documentPreviewPageProvider);

    if (globalEnvelope.envelope.documents == null) {
      return const Scaffold(
        body: BackdropLoader(),
      );
    }

    bool willOpenSaveToDraft() {
      return globalEnvelope.envelope.documents != null &&
          globalEnvelope.envelope.documents!.isNotEmpty &&
          globalEnvelope.envelope.participants != null &&
          globalEnvelope.envelope.participants!.isNotEmpty;
    }

    return PopScope(
      canPop: !willOpenSaveToDraft(),
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final globalEnvelopeState = ref.read(globalEnvelopeProvider);

          if (willOpenSaveToDraft()) {
            print('Opening draft envelope from back navigation');
            openCustomBottomSheet(
                context: context, child: const DraftEnvelope());
            return;
          }

          if (globalEnvelopeState.isDraft) {
            ref.read(docInitiationPageProvider.notifier).reset();
            ref.read(globalEnvelopeProvider.notifier).reset();
            ref.read(documentPreviewPageProvider.notifier).reset();
          } else {
            ref.invalidate(signatureProvider);
            ref.invalidate(userSignatureProvider);
            ref.invalidate(pdfViewerProvider);
            ref.invalidate(documentPreviewPageProvider);
          }
        });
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
                    SigningDocumentHeaderWidget(
                      buttonKey: _editButtonKey,
                    ),
                    SigningDocumentSubHeaderWidget(
                      selectionKey: _documentSelectionKey,
                    ),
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
                            key: _documentPreviewPageKey,
                            child: DocumentPreviewPdf(
                              transformationController:
                                  _transformationController,
                              scrollEnabled: _scrollEnabled,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SigningDocumentFooter(
                      participantSelectionKey: _participantSelectionKey,
                      signingOptionsKey: _signingOptionsKey,
                      documentPreviewPageKey: _documentPreviewPageKey,
                      transformationController: _transformationController,
                    ),
                  ],
                ),
                WalkthroughWidget(
                  highlightedKeys: [
                    _editButtonKey,
                    _documentSelectionKey,
                    _participantSelectionKey,
                    _signingOptionsKey,
                  ],
                  highlightedWidgets: [
                    EditEnvelopeButtonWidget(
                      hasWhiteBorder: true,
                      onTap: () => context.goNamed('DocInitPage'),
                    ),
                    DocumentSelectionButtonWidget(
                      documents: globalEnvelope.envelope.documents ?? [],
                      hasWhiteBorder: true,
                    ),
                    ParticipantSelectionButton(
                      participants: globalEnvelope.envelope.participants ?? [],
                      onParticipantSelected: (newIndex) {},
                      currentParticipant: previewState.currentParticipantIndex,
                      hasWhiteBorder: true,
                    ),
                    SigningOptionsList(
                      hasWhiteBorder: true,
                      documentPreviewPageKey: _documentPreviewPageKey,
                      transformationController: _transformationController,
                    ),
                  ],
                  customWalkthroughWidgets: [
                    DocumentPreviewWalkthrough(
                      title:
                          AppLocalizations.of(context)?.edit_envelope_details ??
                              'Edit envelope details',
                      description: AppLocalizations.of(context)
                              ?.click_on_edit_to_modify_the_envelope_details ??
                          'Click on edit to modify the envelope details',
                      onNext: () {
                        ref
                            .read(walkthroughViewModelProvider.notifier)
                            .nextStep();
                      },
                      pageKey: 'documentPreviewPage',
                    ),
                    DocumentPreviewWalkthrough(
                      title: AppLocalizations.of(context)
                              ?.switch_between_documents ??
                          'Switch between documents',
                      description: AppLocalizations.of(context)
                              ?.choose_the_document_from_dropdown_for_which_you_want_to_add_signatory_placeholders ??
                          'Choose the document from dropdown, for which you want to add signatory placeholders.',
                      onNext: () {
                        ref
                            .read(walkthroughViewModelProvider.notifier)
                            .nextStep();
                      },
                      pageKey: 'documentPreviewPage',
                      width: 279,
                    ),
                    DocumentPreviewWalkthrough(
                      title: AppLocalizations.of(context)?.change_signatories ??
                          'Change signatories',
                      description: AppLocalizations.of(context)
                              ?.click_on_the_badge_to_select_and_change_signatories_from_the_added_list ??
                          'Click on the badge to select and change signatories from the added list',
                      onNext: () {
                        ref
                            .read(walkthroughViewModelProvider.notifier)
                            .nextStep();
                      },
                      pageKey: 'documentPreviewPage',
                    ),
                    DocumentPreviewWalkthrough(
                      title: AppLocalizations.of(context)?.drag_and_drop ??
                          'Drag and drop',
                      description: AppLocalizations.of(context)
                              ?.drag_and_drop_a_field_to_place_it_on_the_document ??
                          'Drag and drop a field to place it on the document',
                      onNext: () {
                        ref
                            .read(walkthroughViewModelProvider.notifier)
                            .completeWalkthrough('documentPreviewPage');
                      },
                      pageKey: 'documentPreviewPage',
                      skipText: AppLocalizations.of(context)?.done ?? 'Done',
                    ),
                  ],
                  pageKey: 'documentPreviewPage',
                  isAbove: const [false, false, true, true],
                  triangleColor: const Color(0xFFFFF6F1),
                  customWalkthroughWidgetWidth: 256.0,
                  isMultiStep: true,
                  positionAlignment: const [
                    PositionAlignment.end,
                    PositionAlignment.start,
                    PositionAlignment.end,
                    PositionAlignment.defaultPosition
                  ],
                  pointerAlignment: const [
                    PositionAlignment.end,
                    PositionAlignment.start,
                    PositionAlignment.end,
                    PositionAlignment.defaultPosition
                  ],
                ),
                if (previewState.isLoading) const BackdropLoader(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
