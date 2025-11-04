import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';

import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/signature_type_bottomsheet_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/v2_signature_widgets/aadhar_webview.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/v3_signature_widgets/v3_otp_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/e_sign_params_dto.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/domain/entities/pdf_page_data.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/add_initials_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/numeric_textbox_form_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/sign_envelope_cta_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/textbox_form_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/upload_image_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_images.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/data/models/control_info_dto.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/position_utils.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/services/location_service.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/download_workflow_documents_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/comments/comments_home_page.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/draggable_signing_placeholder_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/flexi_esign_response_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/viewmodels/document_signing_page_state.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/envelope_signed_bottomsheet.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/document_signing_review_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/views/widgets/more_options_widgets/widgets/attachments_info_widget.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_sign_dto.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/attachment_file_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/document_log_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_envelope_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/attach_document_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/decline_workflow_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/delegate_workflow_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/download_workflow_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/e_signature_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/finish_review_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/get_controls_for_envelope_by_id_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/get_doc_logs_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/get_document_to_sign_by_id_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/get_users_for_delegate_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/initiate_e_sign_my_signature_for_v2_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/initiate_e_sign_my_signature_for_v3_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/share_workflow_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/bottom_nav_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/home_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/search/app/providers/search_page_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:path/path.dart' as path;
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../providers/document_signing_page_provider.dart';

class DocumentSigningPageViewmodel
    extends StateNotifier<DocumentSigningPageState>
    with ResettableNotifier<DocumentSigningPageState> {
  final GetDocumentToSignByIdUsecase _getDocumentToSignByIdUsecase;
  final GetControlsForEnvelopeByIdUsecase _getControlsForEnvelopeByIdUsecase;
  final ShareWorkflowUsecase _shareWorkflowUsecase;
  final DelegateWorkflowUsecase _delegateWorkflowUsecase;
  final DeclineWorkflowUseCase _declineWorkflowUsecase;
  final GetDocLogsUseCase _getDocLogsUseCase;
  final AttachDocumentUseCase _attachDocumentUseCase;
  final NotificationService _notificationService;
  final DownloadWorkflowUsecase _downloadWorkflowUsecase;
  final HomePageViewModel _homePageViewModel;
  final FinishReviewUsecase _finishReviewUsecase;
  final ESignatureUsecase _eSignatureUsecase;
  final InitiateESignMySignatureForV3Usecase
      _initiateESignMySignatureForV3Usecase;
  final InitiateESignMySignatureForV2Usecase
      _initiateESignMySignatureForV2Usecase;
  final GetUsersForDelegateUsecase _getUsersForDelegateUsecase;
  final LocationService _locationService;

  DocumentSigningPageViewmodel(
    this._getDocumentToSignByIdUsecase,
    this._getControlsForEnvelopeByIdUsecase,
    this._shareWorkflowUsecase,
    this._delegateWorkflowUsecase,
    this._declineWorkflowUsecase,
    this._getDocLogsUseCase,
    this._attachDocumentUseCase,
    this._notificationService,
    this._downloadWorkflowUsecase,
    this._homePageViewModel,
    this._finishReviewUsecase,
    this._eSignatureUsecase,
    this._initiateESignMySignatureForV3Usecase,
    this._initiateESignMySignatureForV2Usecase,
    this._locationService,
    this._getUsersForDelegateUsecase,
  ) : super(DocumentSigningPageState(envelope: SigningEnvelopeEntity()));

  @override
  void reset() {
    state = DocumentSigningPageState(envelope: SigningEnvelopeEntity());
  }

  Future<void> initialize(
    int workflowId,
    int templateId, {
    required WidgetRef ref,
    required BuildContext context,
  }) async {
    final currentUser = ref.watch(authProvider).user!;

    try {
      print('Initializing with workflowId: $workflowId');
      state = state.copyWith(isInitializing: true, isLoading: true);

      final documentToSign =
          await _getDocumentToSignByIdUsecase.call(workflowId);
      bool isDelegated = false;

      for (int i = 0; i < documentToSign.signatories.length; i++) {
        final statusId = documentToSign.signatories[i].statusID!;
        if (statusId == '53' &&
            documentToSign.signatories[i].emailID ==
                ref.watch(authProvider).user!.email) {
          isDelegated = true;
        }
      }
      state = state.copyWith(isDelegated: isDelegated);
      final controls = await _getControlsForEnvelopeByIdUsecase.call(
        workflowId,
        currentUser: currentUser,
        ref: ref,
        documentIds: documentToSign.pfDocumentIds.isEmpty
            ? documentToSign.documents
                .map((e) => e.documentId)
                .whereType<int>()
                .toList()
            : documentToSign.pfDocumentIds.whereType<int>().toList(),
        context: context,
        templateId: templateId,
      );

      print('Controls loaded: ${controls.length}');
      print('Current PDF state:');
      final pdfState = ref.read(pdfViewerProvider);
      print('- Container width: ${pdfState.containerWidth}');
      print('- Total pages: ${pdfState.totalPages}');

      final hasSignatureControl =
          controls.any((control) => control.type == PlaceholderType.signature);

      state = state.copyWith(
        envelope: documentToSign,
        controls: controls,
        templateId: templateId,
        isReviewer: !hasSignatureControl,
      );
    } catch (e) {
      print('Error in initialize: $e');
    } finally {
      state = state.copyWith(isLoading: false, isInitializing: false);
    }
  }

  void rescaleControlsToActualSize(
    double containerWidth,
    List<PdfPageData> pdfPages,
  ) {
    print('\n=== RESCALE START ===');
    print('Container width: $containerWidth');
    print('PDF pages count: ${pdfPages.length}');
    print('PDF pages details:');
    for (var page in pdfPages) {
      print(
          'Doc ${page.documentIndex} Page ${page.pageIndex}: ${page.originalSize}');
    }

    Map<String, double> heightMap = {};
    double currentHeight = 0;

    for (var page in pdfPages) {
      String pageKey = '${page.documentIndex}_${page.pageIndex}';
      heightMap[pageKey] = currentHeight;
      double scaleFactor = containerWidth / page.originalSize.width;
      double pageHeight = page.originalSize.height * scaleFactor;

      print('\nPage $pageKey:');
      print('- Original size: ${page.originalSize}');
      print('- Scale factor: $scaleFactor');
      print('- Scaled height: $pageHeight');
      print('- Starting at Y: $currentHeight');

      currentHeight += pageHeight;
    }

    print('\nHeight map for pages:');
    heightMap.forEach((key, value) => print('$key -> $value'));

    print('\nControls to process:');
    state.controls.forEach((control) {
      print(
          'Control: docIndex=${control.documentIndex}, pageIndex=${control.pageIndex}');
    });

    final updatedControls = state.controls.map((control) {
      print('\n-------------------');
      String pageKey = '${control.documentIndex}_${control.pageIndex}';
      print('Processing control for $pageKey:');
      print('- Control details: ${control.dataControlId} (${control.type})');
      print('- Original position: ${control.position}');

      try {
        // Print matching criteria
        print('Looking for page with:');
        print('- Document index: ${control.documentIndex}');
        print('- Page index: ${control.pageIndex}');

        var pageData = pdfPages.firstWhere(
          (page) {
            print(
                'Checking page: doc=${page.documentIndex}, page=${page.pageIndex}');
            return page.documentIndex == control.documentIndex &&
                page.pageIndex == control.pageIndex;
          },
        );

        final scaled = PositionUtils.scaleToActualSize(
          coordinates: UiCoordinates(
            position: control.position,
            size: control.size,
          ),
          originalPageSize: PositionUtils.defaultPageSize,
          actualPageSize: pageData.originalSize,
          containerWidth: containerWidth,
        );

        double yOffset = heightMap[pageKey] ?? 0;
        print('- Scaled position: ${scaled.position}');
        print('- Height offset: $yOffset');
        print(
            '- Final position: (${scaled.position.dx}, ${scaled.position.dy + yOffset})');

        return control.copyWith(
          position: Offset(scaled.position.dx, scaled.position.dy + yOffset),
          size: scaled.size,
        );
      } catch (e) {
        print('!!! ERROR: Could not find matching page for control');
        print('Available page combinations:');
        pdfPages.forEach(
            (p) => print('doc=${p.documentIndex}, page=${p.pageIndex}'));
        return control;
      }
    }).toList();

    state = state.copyWith(controls: updatedControls);
    print('\n=== RESCALE END ===\n');
  }

  List<Widget> buildControls({
    required TransformationController transformationController,
    required ValueNotifier<bool> scrollEnabled,
    required WidgetRef ref,
  }) {
    final pdfState = ref.watch(pdfViewerProvider);
    final selectedFieldIndex = state.currentControlField;

    return state.controls.asMap().entries.map((entry) {
      final index = entry.key;
      final control = entry.value;
      return DraggableSigningPlaceholderWidget(
        key: ValueKey(index),
        element: control,
        transformationController: transformationController,
        onClick: onHandleControlClick,
        isInteractionAllowed: false,
        scrollEnabled: scrollEnabled,
        totalPages: pdfState.totalPages,
        signatureNeeded: true,
        isSelected: index == selectedFieldIndex,
      );
    }).toList();
  }

  void goToNextField(WidgetRef ref) {
    if (state.currentControlField + 1 >= state.controls.length) {
      return;
    }
    state = state.copyWith(currentControlField: state.currentControlField + 1);
    final indices = getCurrentControlFieldIndices();

    print(
        "🟢 Calling scrollToDocument with: DocumentIndex=${indices['documentIndex']}, PageIndex=${indices['pageIndex']}");

    ref.read(pdfViewerProvider.notifier).updateDocumentAndPageIndex(
        indices['documentIndex']!, indices['pageIndex']!);
  }

  void goToPreviousField(WidgetRef ref) {
    if (state.currentControlField - 1 < 0) {
      return;
    }
    state = state.copyWith(currentControlField: state.currentControlField - 1);
    final indices = getCurrentControlFieldIndices();

    print(
        "🟢 Calling scrollToDocument with: DocumentIndex=${indices['documentIndex']}, PageIndex=${indices['pageIndex']}");

    ref.read(pdfViewerProvider.notifier).updateDocumentAndPageIndex(
        indices['documentIndex']!, indices['pageIndex']!);
  }

  // Method to get the documentIndex and pageIndex of the current control field
  Map<String, int> getCurrentControlFieldIndices() {
    if (state.controls.isEmpty ||
        state.currentControlField >= state.controls.length) {
      return {
        'documentIndex': -1,
        'pageIndex': -1
      }; // Return invalid indices if out of bounds
    }

    final currentControl = state.controls[state.currentControlField];
    return {
      'documentIndex': currentControl.documentIndex ?? 0,
      'pageIndex': currentControl.pageIndex,
    };
  }

  void shareWorkflow(
    BuildContext context,
    String email,
    String messageContent,
    bool isAttached,
  ) async {
    try {
      if (email.trim().isEmpty) {
        throw Exception('Email cannot be empty.');
      }

      final workflowId = state.envelope.workflowId;
      if (workflowId.toString().trim().isEmpty) {
        throw Exception('Workflow ID is missing.');
      }

      state = state.copyWith(isLoading: true);

      final isShared = await _shareWorkflowUsecase.call(
        workflowId,
        email,
        messageContent,
        isAttached,
      );

      if (isShared) {
        _notificationService.showSuccessSnackBar(
          'Workflow shared successfully.',
        );
        // Navigator.pop(context);
      }
    } catch (e) {
      _notificationService.showErrorSnackBar(
        'Error sharing workflow',
      );
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> getUsersToDelegate() async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _getUsersForDelegateUsecase.call();
      if (response.isEmpty) {
        _notificationService
            .showErrorSnackBar("No users to delegate, Please Try Again");
      } else {
        if (!mounted) return;
        state = state.copyWith(
          usersForDelegate: response,
          filteredUsersForDelegate: response,
        );
      }
    } catch (e) {
      _notificationService
          .showErrorSnackBar(e.toString().split('Exception: ')[1]);
    } finally {
      if (mounted) state = state.copyWith(isLoading: false);
    }
  }

  updateDelegateUserName(String name) {
    state = state.copyWith(
        delegateToSomeoneEntity:
            state.delegateToSomeoneEntity.copyWith(name: name));
  }

  updateDelegateUserEmail(String email) {
    state = state.copyWith(
        delegateToSomeoneEntity:
            state.delegateToSomeoneEntity.copyWith(email: email));
  }

  updateDelegateUserReason(String reason) {
    state = state.copyWith(
        delegateToSomeoneEntity:
            state.delegateToSomeoneEntity.copyWith(reason: reason));
  }

  Future<void> filterUsersForDelegateByEmail(String query) async {
    if (query == '') {
      state = state.copyWith(filteredUsersForDelegate: state.usersForDelegate);
      return;
    }

    final filtered = state.usersForDelegate.where((user) {
      final emailLower = user.emailId.toLowerCase();
      final queryLower = query.toLowerCase();
      final nameLower = user.fullName.toLowerCase();

      return (emailLower.contains(queryLower) ||
          nameLower.contains(queryLower));
    }).toList();

    state = state.copyWith(filteredUsersForDelegate: filtered);
  }

  Future<void> delegateWorkflow(
    BuildContext context,
    WidgetRef ref,
  ) async {
    state = state.copyWith(isLoading: true);

    try {
      final response = await _delegateWorkflowUsecase.call(
        state.envelope.workflowId,
        state.delegateToSomeoneEntity.email,
        state.delegateToSomeoneEntity.name,
        state.delegateToSomeoneEntity.reason,
      );
      if (response == false) {
        _notificationService.showErrorSnackBar(
            "Failed to delegate workflow. Please try again.");
      } else {
        resetDeclinedRemark();
        ref.read(signatureProvider.notifier).reset();
        ref.read(userSignatureProvider.notifier).reset();
        // reset();
        ref.read(homePageProvider.notifier).reinitialize(ref);
        ref.invalidate(signatureProvider);
        ref.invalidate(userSignatureProvider);
        ref.invalidate(searchPageProvider);

        openCustomBottomSheet(
          context: context,
          child: DocumentSigningAttachmentsInfoWidget(
            title: '',
            imageAssetPath: AppImages.attachmentsGroupImage,
            infoText:
                'Delegated the signature to ${state.delegateToSomeoneEntity.name} (${state.delegateToSomeoneEntity.email}) successfully',
            onOkayPressed: () {
              reset();
              ref.read(bottomNavProvider).onHomePressed(context);
              _homePageViewModel.reinitialize(ref);
            },
            label: 'Okay',
          ),
        );
      }
    } catch (e) {
      _notificationService
          .showErrorSnackBar(e.toString().split('Exception: ')[1]);
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void resetDeclinedRemark() {
    state = state.copyWith(declinedRemark: '');
  }

  Future<void> declineWorkflow(
    BuildContext context,
    String remarks,
    WidgetRef ref,
  ) async {
    try {
      if (remarks.isEmpty) {
        _notificationService.showErrorSnackBar('Remarks cannot be empty.');
      }
      if (state.envelope.workflowId.isNaN || state.envelope.workflowId == 0) {
        _notificationService.showErrorSnackBar('Workflow ID is missing.');
      }
      state = state.copyWith(isLoading: true);

      // Call the decline workflow use case
      final declinedResponse = await _declineWorkflowUsecase.call(
        state.envelope.workflowId,
        remarks,
      );
      if (declinedResponse) {
        resetDeclinedRemark();
        ref.read(signatureProvider.notifier).reset();
        ref.read(userSignatureProvider.notifier).reset();
        reset();
        ref.read(homePageProvider.notifier).reinitialize(ref);
        openCustomBottomSheet(
            context: context,
            child: DocumentSigningAttachmentsInfoWidget(
              infoText:
                  'We have informed the participants that the envelope has been declined',
              imageAssetPath: AppImages.envelopeDeclinedImage,
              title: "Envelope Declined",
              onOkayPressed: () async {
                ref.read(bottomNavProvider).onHomePressed(context);
                _homePageViewModel.reinitialize(ref);
              },
              label: 'Got it',
            ));
      } else {
        // Show error Snackbar
        _notificationService.showErrorSnackBar(
          'Error declining workflow:',
        );
        Navigator.pop(context);
      }
    } catch (e) {
      // Show error Snackbar
      _notificationService.showErrorSnackBar(
        'Error declining workflow: ${e.toString()}',
      );
      Navigator.pop(context);
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void updateDeclinedRemark(String remark) {
    state = state.copyWith(declinedRemark: remark);
  }

  Future<List<DocumentLogEntity>> getDocLogs(
      String? documentIdString, String year) async {
    try {
      // final logs = await _getDocLogsUseCase.call("464500");
      final logs = await _getDocLogsUseCase.call(documentIdString!, year);
      return logs;
    } catch (e) {
      // Handle error appropriately
      print('Error fetching document logs: $e');
      // Return empty list instead of null
      return [];
    }
  }

  // Add a new attachment
  void addAttachment(AttachmentFileEntity attachment) {
    state = state.copyWith(
      attachments: [...state.attachments, attachment],
    );
  }

  // Add multiple attachments
  void addAttachments(List<AttachmentFileEntity> newAttachments) {
    state = state.copyWith(
      attachments: [...state.attachments, ...newAttachments],
    );
  }

  // Update attachment progress
  void updateAttachmentProgress(String id, double progress) {
    final updatedAttachments = state.attachments.map((attachment) {
      if (attachment.id == id) {
        return attachment.copyWith(progress: progress);
      }
      return attachment;
    }).toList();

    state = state.copyWith(attachments: updatedAttachments);
  }

  // Update attachment status
  void updateAttachmentStatus(String id, String status) {
    final updatedAttachments = state.attachments.map((attachment) {
      if (attachment.id == id) {
        return attachment.copyWith(status: status);
      }
      return attachment;
    }).toList();

    state = state.copyWith(attachments: updatedAttachments);
  }

  // Remove attachment
  void removeAttachment(String id) {
    state = state.copyWith(
      attachments:
          state.attachments.where((attachment) => attachment.id != id).toList(),
      base64Files: state.base64Files.where((file) => file['id'] != id).toList(),
    );
  }

  // Clear all attachments
  void clearAttachments() {
    state = state.copyWith(
      attachments: [],
      base64Files: [],
    );
  }

  // Add base64 files
  void addBase64Files(List<Map<String, String>> base64Files) {
    state = state.copyWith(
      base64Files: [...state.base64Files, ...base64Files],
    );
  }

  // Process attachments with base64 conversion
  Future<void> processAttachments(
      List<AttachmentFileEntity> attachments) async {
    try {
      // Add attachments to state
      addAttachments(attachments);

      List<Map<String, String>> processedBase64Files = [];

      // Process each attachment
      for (var attachment in attachments) {
        try {
          // Update status to processing
          updateAttachmentStatus(attachment.id, 'processing');

          String? base64String;

          // Try to get base64 from bytes first
          if (attachment.bytes != null) {
            base64String = base64Encode(attachment.bytes!);
          }
          // If bytes are not available, try to read from path
          else if (attachment.path != null) {
            final file = File(attachment.path!);
            if (await file.exists()) {
              final bytes = await file.readAsBytes();
              base64String = base64Encode(bytes);
            } else {
              throw Exception('File not found: ${attachment.path}');
            }
          } else {
            throw Exception('No valid file data found');
          }

          if (base64String != null && base64String.isNotEmpty) {
            processedBase64Files.add({
              'id': attachment.id,
              'name': attachment.name,
              'base64': base64String,
            });

            // Update status to ready
            updateAttachmentStatus(attachment.id, 'ready');
          } else {
            throw Exception('Failed to convert file to base64');
          }
        } catch (e) {
          print('Error processing attachment ${attachment.name}: $e');
          updateAttachmentStatus(attachment.id, 'error');
        }
      }

      // Add all successfully processed base64 files at once
      if (processedBase64Files.isNotEmpty) {
        addBase64Files(processedBase64Files);
      }
    } catch (e) {
      print('Error in processAttachments: $e');
      rethrow;
    }
  }

  // Simulated upload function (replace with actual upload logic)

  Future<void> handleAddAttachment(BuildContext context) async {
    try {
      if (state.base64Files.isEmpty) {
        _notificationService.showErrorSnackBar(
          'No attachments to upload.',
        );
        return;
      }

      state = state.copyWith(isLoading: true);

      // Create a list to track failed uploads
      List<String> failedUploads = [];

      // Process each file sequentially
      for (int i = 0; i < state.base64Files.length; i++) {
        try {
          final fileData = state.base64Files[i];

          // Validate required fields
          final name = fileData['name'];
          final base64 = fileData['base64'];
          final id = fileData['id'];

          if (name == null ||
              base64 == null ||
              id == null ||
              name.isEmpty ||
              base64.isEmpty ||
              id.isEmpty) {
            throw Exception('Invalid attachment data');
          }

          // Update status to uploading
          updateAttachmentStatus(id, 'uploading');

          // Attempt to attach document
          await _attachDocumentUseCase.call(
            name,
            base64,
            id,
          );

          // Update status to completed
          updateAttachmentStatus(id, 'completed');
        } catch (e) {
          print('Error uploading attachment: $e');
          failedUploads.add(state.base64Files[i]['name'] ?? 'Unknown file');

          // Update status to error for this specific attachment
          final id = state.base64Files[i]['id'];
          if (id != null) {
            updateAttachmentStatus(id, 'error');
          }
        }
      }

      if (failedUploads.isEmpty) {
        _notificationService.showSuccessSnackBar(
          'Attachments added successfully.',
        );
        Navigator.pop(context);
      } else {
        // Show error for failed uploads
        _notificationService.showErrorSnackBar(
          'Failed to upload: ${failedUploads.join(", ")}',
        );
      }
    } catch (e) {
      print('Error in handleAddAttachment: $e');
      _notificationService.showErrorSnackBar(
        'Error adding attachments: ${e.toString()}',
      );
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> downloadWorkflow(BuildContext context) async {
    try {
      state = state.copyWith(isDownloading: true);

      if (state.isDownloading) {
        _notificationService.showDownloadingSnackBar(
          'Downloading workflow files...',
          isDismissible: false,
        );
      }

      // Get PDF files from usecase
      final pdfFiles = await _downloadWorkflowUsecase.call(
        state.envelope.workflowId,
      );

      if (pdfFiles.isEmpty) {
        _notificationService.showErrorSnackBar('No PDF files found');
        state = state.copyWith(isLoading: false, isDownloading: false);
        return;
      }

      // Filter and collect base64 strings that meet criteria
      List<Uint8List> pdfBytesList = [];

      for (var pdfFile in pdfFiles) {
        if (pdfFile.isAttachment == false &&
            pdfFile.base64FileData != null &&
            pdfFile.documentId != null) {
          try {
            final bytes = base64Decode(pdfFile.base64FileData!);
            pdfBytesList.add(bytes);
          } catch (e) {
            print('Error decoding PDF file: $e');
          }
        }
      }

      if (pdfBytesList.isEmpty) {
        _notificationService.showErrorSnackBar('No valid PDF files to process');
        state = state.copyWith(isLoading: false, isDownloading: false);
        return;
      }

      if (state.isDownloading) {
        _notificationService.showDownloadingSnackBar(
          'Processing PDF files...',
          isDismissible: false,
        );
      }

      // Create a new PDF document
      final mergedPdf = pw.Document();

      // Process each PDF
      for (var pdfBytes in pdfBytesList) {
        try {
          // Create a PDF document from bytes
          final pdf = await Printing.raster(pdfBytes);

          await for (final page in pdf) {
            final image = await page.toImage();
            final bytes = await image.toByteData(format: ImageByteFormat.png);

            if (bytes != null) {
              final pageImage = pw.MemoryImage(bytes.buffer.asUint8List());

              mergedPdf.addPage(
                pw.Page(
                  build: (pw.Context context) {
                    return pw.Center(
                      child: pw.Image(pageImage),
                    );
                  },
                ),
              );
            }
          }
        } catch (e) {
          print('Error processing PDF: $e');
        }
      }

      if (state.isDownloading) {
        _notificationService.showDownloadingSnackBar(
          'Saving merged PDF...',
          isDismissible: false,
        );
      }

      // Get appropriate directory for saving file based on platform
      final Directory directory = await Utils.getAppropriateDirectory();
      final timestamp = DateTime.now().millisecondsSinceEpoch.toString();
      final fileName = 'merged_$timestamp.pdf';
      final outputPath = path.join(directory.path, fileName);

      // Save the merged PDF
      final file = File(outputPath);
      await file.writeAsBytes(await mergedPdf.save());

      // Show success message after completion
      _notificationService.showSuccessSnackBar(
        'PDF saved as $fileName',
      );
      print('PDF saved to: $outputPath');

      state = state.copyWith(isLoading: false, isDownloading: false);
    } catch (e) {
      state = state.copyWith(isLoading: false, isDownloading: false);
      _notificationService.showErrorSnackBar(
        'Error downloading workflow: ${e.toString()}',
      );
    } finally {
      state = state.copyWith(isDownloading: false);
    }
  }

  void onHandleControlClick(
      DraggableElementEntity control, BuildContext context, WidgetRef ref) {
    final currentUser = ref.read(authProvider).user;
    switch (control.type) {
      case PlaceholderType.signature:
        _handleSignatureClick(control, context);
        break;

      case PlaceholderType.textbox:
        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            isTextbox: true,
            label: 'Textbox',
            initialText: control.data ?? '',
            hintText: 'Enter text here',
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;

      case PlaceholderType.checkbox:
        _handleCheckboxClick(control, context);
      case PlaceholderType.radio:
        _handleRadioClick(control, context);
        break;

      case PlaceholderType.qrCode:
      case PlaceholderType.qrDisclaimer:
        break;

      case PlaceholderType.photo:
        openCustomBottomSheet(
            context: context,
            child: UploadImageWidget(
              label: 'Upload Photo',
              onUploadClick: (value) {
                _updateField(value, control, context);
              },
            ));
        break;
      case PlaceholderType.stamp:
        openCustomBottomSheet(
            context: context,
            child: UploadImageWidget(
              label: 'Company stamp',
              onUploadClick: (value) {
                _updateField(value, control, context);
              },
            ));
        break;

      case PlaceholderType.name:
        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            label: 'Name',
            hintText: 'Enter name',
            initialText: control.data ?? currentUser?.name ?? '',
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;
      case PlaceholderType.email:
        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            label: 'Email',
            hintText: 'Enter email',
            initialText: control.data ?? currentUser?.email ?? '',
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;
      case PlaceholderType.designation:
        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            label: 'Designation',
            hintText: 'Enter designation',
            initialText: control.data ??
                currentUser?.profileDetailsEntity!.designation ??
                '',
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;
      case PlaceholderType.department:
        final raw =
            control.data ?? currentUser?.profileDetailsEntity?.department ?? '';
        final initialDept =
            raw.isNotEmpty ? raw[0].toUpperCase() + raw.substring(1) : '';

        openCustomBottomSheet(
          context: context,
          child: TextboxFormWidget(
            label: 'Department',
            hintText: 'Enter Department',
            initialText: initialDept,
            onApplyPressed: (value) {
              final formatted = value.isNotEmpty
                  ? value[0].toUpperCase() + value.substring(1)
                  : value;
              _updateField(formatted, control, context);
            },
          ),
        );
        break;
      case PlaceholderType.mobile:
        openCustomBottomSheet(
          context: context,
          child: NumericTextboxFormWidget(
            label: 'Mobile number',
            initialText: control.data ?? '',
            hintText: 'Enter mobile number',
            isMobileNumber: true,
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );

      case PlaceholderType.idNumber:
        openCustomBottomSheet(
          context: context,
          child: NumericTextboxFormWidget(
            label: 'Identification number',
            initialText: control.data ?? '',
            hintText: 'Eg: 234567865432111',
            isMobileNumber: false,
            onApplyPressed: (value) {
              _updateField(value, control, context);
            },
          ),
        );
        break;

      case PlaceholderType.initials:
        openCustomBottomSheet(
          context: context,
          child: const AddInitialsWidget(),
        );
        break;
    }
  }

  // Private helper methods
  void _handleSignatureClick(
      DraggableElementEntity control, BuildContext context) {
    openCustomBottomSheet(
      context: context,
      child: const SignatureTypeBottomSheet(
        flowType: FlowType.signingFlow,
      ),
    );
  }

  void _handleCheckboxClick(
      DraggableElementEntity control, BuildContext context) {
    // Update the controls list by toggling the isChecked property
    final updatedControls = state.controls.map((e) {
      return e.dataControlId == control.dataControlId
          ? e.copyWith(isChecked: !(e.isChecked ?? false))
          : e;
    }).toList();

    // Update the state with the new controls list
    state = state.copyWith(controls: updatedControls);
  }

  // not working
  void _handleRadioClick(DraggableElementEntity control, BuildContext context) {
    // Get all controls with the same group name

    print('Control - ${control.groupName}');
    final groupControls =
        state.controls.where((e) => e.groupName == control.groupName).toList();

    // Extract options from the group controls
    final options = groupControls
        .map((e) => e.caption != null && e.caption!.isNotEmpty
            ? e.caption!
            : 'Option ${groupControls.indexOf(e) + 1}')
        .toList();

    // Get the option text for the clicked control
    final clickedOption =
        control.caption ?? 'Option ${groupControls.indexOf(control) + 1}';

    // Find the selected index of the clicked option
    final selectedIndex = options.indexOf(clickedOption);

    // Update all controls in the same group
    final updatedControls = state.controls.map((e) {
      if (control.groupName != null && e.groupName == control.groupName) {
        // Get the option text for this control
        final controlOption =
            e.caption ?? 'Option ${groupControls.indexOf(e) + 1}';

        return e.copyWith(
          selectedOptionIndex: selectedIndex,
          isChecked: options.indexOf(controlOption) == selectedIndex,
        );
      }
      return e; // Leave other controls unchanged
    }).toList();

    // Update the state with the modified controls
    state = state.copyWith(controls: updatedControls);
  }

  void handleInitialsField(
      BuildContext context, DraggableElementEntity element) {
    openCustomBottomSheet(
      context: context,
      child: const AddInitialsWidget(),
    );
  }

  _updateField(
      String value, DraggableElementEntity control, BuildContext context) {
    final updatedControls = state.controls.map((c) {
      if (c.dataControlId == control.dataControlId) {
        return control.copyWith(data: value);
      }
      return c;
    }).toList();

    state = state.copyWith(controls: updatedControls);

    Navigator.pop(context);
  }

  bool isFinishSigningEnabled(
      String? signature, bool? isV3orV2Enabled, String? initials) {
    final complete = state.controls.every((element) {
      bool isValid = false;

      if (element.type == PlaceholderType.name ||
          element.type == PlaceholderType.email ||
          element.type == PlaceholderType.designation ||
          element.type == PlaceholderType.department ||
          element.type == PlaceholderType.mobile ||
          element.type == PlaceholderType.idNumber) {
        isValid = true;
      } else if (element.type == PlaceholderType.signature) {
        isValid = isV3orV2Enabled == true
            ? true
            : signature != null && signature.isNotEmpty;
      } else if (element.type == PlaceholderType.checkbox) {
        if (element.isMandetory == true) {
          isValid = element.isChecked ?? false;
        } else {
          isValid = true;
        }
      } else if (element.type == PlaceholderType.radio) {
        if (element.groupName == null) {
          isValid = false;
        } else {
          final groupControls = state.controls
              .where((e) => e.groupName == element.groupName)
              .toList();
          isValid = groupControls.any((e) => e.isChecked == true);
        }
      } else if (element.type == PlaceholderType.initials) {
        isValid = initials != null && initials.isNotEmpty;
      } else if (element.type == PlaceholderType.textbox) {
        if (element.isMandetory == true) {
          isValid = element.data != null && element.data!.isNotEmpty;
        } else {
          isValid = true;
        }
      } else {
        isValid = element.data != null && element.data!.isNotEmpty;
      }

      return isValid;
    });

    return complete;
  }

  Future<String> getLocation() async {
    return await _locationService.getLocation();
  }

  Future<String> getGeoTaggingLocation() async {
    return await _locationService.getGeoTaggingLocation();
  }

  Future<ESignDto> _convertToEsignDto({
    ESignParamsDto? eSignParams,
    String? reason,
    String? reviewerComment,
    String? signatureImage,
    required WidgetRef ref,
    int? authModeForEsignV2,
    int? esignVersion,
    required BuildContext context,
  }) async {
    final currentUser = ref.watch(authProvider).user;
    final signatureState = ref.watch(signatureProvider);

    final groupedControls = state.controls
        .where((control) => control.type != PlaceholderType.signature)
        .fold<Map<int, List<DraggableElementEntity>>>({}, (map, control) {
      if (control.documentId != null) {
        final list = map[control.documentId] ?? [];
        list.add(control);
        map[control.documentId!] = list;
      }
      return map;
    });

    final controlInfo = groupedControls.entries.map((entry) {
      final documentId = entry.key;
      final controls = entry.value;

      final controlList = controls.map((control) {
        String controlValue = '';

        // Determine control value based on type
        switch (control.type) {
          case PlaceholderType.name:
            controlValue = control.data ?? currentUser?.name ?? '';
            break;
          case PlaceholderType.email:
            controlValue = control.data ?? currentUser?.email ?? '';
            break;
          case PlaceholderType.designation:
            controlValue = control.data ??
                currentUser?.profileDetailsEntity?.designation ??
                '';
            break;
          case PlaceholderType.department:
            controlValue = control.data ??
                currentUser?.profileDetailsEntity?.department ??
                '';
            break;
          case PlaceholderType.checkbox:
          case PlaceholderType.radio:
            controlValue = control.isChecked ?? false ? 'true' : '';
            break;
          case PlaceholderType.initials:
            controlValue = signatureState.userInitials ?? '';
            break;
          default:
            controlValue = control.data ?? '';
        }

        return ControlList(
          dataControlId: control.dataControlId ?? '',
          controlValue: controlValue,
        );
      }).toList();

      return ControlInfoDTO(
        pfDocumentId: documentId,
        controlList: controlList,
      );
    }).toList();

    final hsmCertificateId = currentUser!.isHsmEnabled!
        ? signatureState.selectedHsmCertificateId
        : -1;
    final hsmCertificatePin = currentUser.isHsmEnabled!
        ? signatureState.selectedHsmCertificatePin
        : '';

    final location = ref.read(signatureProvider).location;
    final userSignatureState = ref.read(userSignatureProvider);

    final updatedLocation = !(currentUser.isLocationEnabled ?? false) &&
            userSignatureState.version == SignatureType.eSignature
        ? null
        : location;

    String getSigningReason() {
      switch (userSignatureState.version) {
        case SignatureType.eSignature:
          return (currentUser.isLocationEnabled ?? false)
              ? signatureState.signingReason
              : '';
        case SignatureType.v2:
        case SignatureType.v3:
          return signatureState.signingReason;
      }
    }

    return ESignDto.fromState(
      state.envelope,
      reason: reason ?? getSigningReason(),
      reviewerComment: reviewerComment,
      signatureImage: signatureImage,
      location: updatedLocation,
      geoTagging: '',
      controlInfo: controlInfo,
      authModeForEsignV2: authModeForEsignV2,
      esignVersion: esignVersion,
      eSignParams: eSignParams,
      hsmCertificateId: hsmCertificateId,
      hsmCertificatePin: hsmCertificatePin,
      templateId: state.templateId,
    );
  }

  Future<void> finishSigning(
      BuildContext context, WidgetRef ref, String? signature) async {
    state = state.copyWith(isLoading: true);

    print('Inside Finish Signing Envelope.....');
    ESignParamsDto? esignParams;

    if (state.esignResponseEntity != null) {
      if (state.esignResponseEntity!.responseCode != null) {
        final signatureState = ref.watch(signatureProvider);

        esignParams = ESignParamsDto(
          authId: signatureState.v3OtpResponse?.authId ?? '',
          documentIds:
              state.envelope.documents.map((e) => e.documentId!).toList(),
          esignVersion: 3,
          nonce: signatureState.v3OtpResponse?.nonce ?? '',
          otp: signatureState.v3Otp ?? '1234',
          otpType: 'S',
          pin: signatureState.v3Pin,
          responseCode: state.esignResponseEntity!.responseCode ?? '',
          signerId: signatureState.v3SignerId,
          transactionNumber: state.esignResponseEntity!.transactionNumber ?? '',
        );
      } else {
        esignParams = ESignParamsDto(
          documentIds:
              state.envelope.documents.map((e) => e.documentId!).toList(),
          esignVersion: 2,
          responseCode: state.esignResponseEntity!.responseCode ?? '',
          transactionNumber: state.esignResponseEntity!.transactionNumber ?? '',
        );
      }
    }

    try {
      final dto = await _convertToEsignDto(
        signatureImage: signature,
        ref: ref,
        context: context,
        eSignParams: esignParams,
      );

      final response = await _eSignatureUsecase.call(dto);
      print('Response - $response');

      if (response.isSuccess) {
        ref.read(signatureProvider.notifier).reset();
        ref.read(userSignatureProvider.notifier).reset();
        reset();
        ref.read(homePageProvider.notifier).reinitialize(ref);

        openCustomBottomSheet(
          context: context,
          child: const EnvelopeSignedBottomsheet(),
        );
      } else {
        _notificationService.showErrorSnackBar(response.messages[0]);
      }
    } on CustomException catch (e) {
      print('CustomError signing envelope: $e');
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      print('Error signing envelope: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      print('State - $state');

      state = state.copyWith(
          isLoading: false, signingStatus: SigningStatus.pending);
    }
  }

  Future<void> finishReviewing(BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      final dto = await _convertToEsignDto(
        reason: 'Reviewing',
        reviewerComment: state.reviewerComment,
        ref: ref,
        context: context,
      );

      final response = await _finishReviewUsecase.call(dto);
      print('Response - $response');

      if (response.isSuccess) {
        ref.read(signatureProvider.notifier).reset();
        ref.read(userSignatureProvider.notifier).reset();
        reset();
        ref.read(homePageProvider.notifier).reinitialize(ref);

        openCustomBottomSheet(
          context: context,
          child: DocumentSigningAttachmentsInfoWidget(
            infoText: '',
            imageAssetPath: 'assets/images/doc-review.png',
            title: 'Document has been \n successfully reviewed',
            onOkayPressed: () {
              ref.read(bottomNavProvider).onHomePressed(context);
              // Add any additional navigation or actions after declining
            },
            label: 'Go to home',
          ),
        );
      } else {
        _notificationService.showErrorSnackBar(response.messages[0]);
      }
    } on CustomException catch (e) {
      print('CustomError signing envelope: $e');
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      print('Error signing envelope: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      print('State - $state');

      state = state.copyWith(isLoading: false);
    }
  }

  void handleFinishSigningClick(
      BuildContext context, WidgetRef ref, String? signature) async {
    print('handleFinishSigningClick ');
    print('state.signingStatus - ${state.signingStatus}');

    if (state.signingStatus == SigningStatus.signed) {
      // Directly call finishSigning instead of showing the bottom sheet
      await finishSigning(context, ref, signature);
    } else if (state.signingStatus == SigningStatus.processing) {
      if (ref.watch(userSignatureProvider).v2OrV3Enabled) {
        print('handling v2 and v3 signatures');
        if (ref.watch(userSignatureProvider).version == SignatureType.v3) {
          onToV3(context);
        }
      }
    }
  }

  void handleFinishReviewingClick(BuildContext context, WidgetRef ref) async {
    openCustomBottomSheet(
      context: context,
      child: DocumentSigningReviewWidget(initialText: state.reviewerComment),
    );
  }

  void onToV3(BuildContext context) {
    print('opening V3 otp bottomsheet');
    openCustomBottomSheet(
      context: context,
      isFlexible: false,
      child: const V3OtpBottomsheet(
        flowType: FlowType.signingFlow,
      ),
    );
  }

  void updateReview(String comment) {
    state = state.copyWith(reviewerComment: comment);
  }

  void clearReview() {
    state = state.copyWith(reviewerComment: '');
  }

  void documentComments(BuildContext context, WidgetRef ref, int workflowId) {
    ref.read(workflowIdProvider.notifier).state = workflowId;
    openCustomBottomSheet(context: context, child: const CommentsHomePage());
  }

  void updateSignatureStatus(SigningStatus status) {
    state = state.copyWith(signingStatus: status);
  }

  Future<void> handleV3ProcessForSignature(
      BuildContext context, WidgetRef ref) async {
    try {
      final response = await initiateESignMySignatureForV3(
        ref,
        context,
      );

      setFlexiEsign(response);

      if (response.isSuccess) {
        ref.read(signatureProvider.notifier).addV3Badge();
        updateSignatureStatus(SigningStatus.processing);
        ref.read(userSignatureProvider.notifier).setVersionToV3();
        context.pop();
      }
    } catch (e) {
      print('Error initiating V3 flexi esign: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      // _globalEnvelopeViewModel.resetFlexiEsign();
    }
  }

  Future<void> openAadarVerificationView(
      BuildContext context, WidgetRef ref) async {
    try {
      final response = await initiateESignMySignatureForV2(ref, context);

      state = state.copyWith(esignResponseEntity: response);

      setFlexiEsign(response);

      String cleanRedirectUrl = Utils.cleanUrl(response.redirectURL!);

      if (response.redirectURL != null) {
        await AadharWebView.show(
          context,
          cleanRedirectUrl,
          onComplete: (success) {
            if (success) {
              _notificationService.showSuccessSnackBar(
                  'Aadhaar signing completed successfully');

              ref.read(homePageProvider.notifier).reinitialize(ref);

              ref.invalidate(documentSigningPageProvider);
              ref.invalidate(signatureProvider);
              ref.invalidate(userSignatureProvider);
              ref.read(bottomNavProvider).onHomePressed(context);
            } else {
              _notificationService
                  .showErrorSnackBar('Aadhaar verification was cancelled ');
            }
          },
        );
      } else {
        _notificationService
            .showErrorSnackBar('Error: No redirect URL provided');
        return;
      }
    } catch (e) {
      print('Error initiating flexi esign: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      // _globalEnvelopeViewModel.resetFlexiEsign();
      context.pop();
    }
  }

  Future<FlexiEsignResponseEntity> initiateESignMySignatureForV3(
      WidgetRef ref, BuildContext context) async {
    ESignDto esignDto = await _convertToEsignDto(
      ref: ref,
      context: context,
    );

    final response = await _initiateESignMySignatureForV3Usecase.call(esignDto);
    return response;
  }

  Future<FlexiEsignResponseEntity> initiateESignMySignatureForV2(
      WidgetRef ref, BuildContext context) async {
    ESignDto esignDto = await _convertToEsignDto(ref: ref, context: context);

    final response = await _initiateESignMySignatureForV2Usecase.call(esignDto);
    return response;
  }

  setFlexiEsign(FlexiEsignResponseEntity esignResponseEntity) {
    state = state.copyWith(esignResponseEntity: esignResponseEntity);
  }

  resetFlexiEsign() {
    state =
        state.copyWith(esignResponseEntity: const FlexiEsignResponseEntity());
  }

  Future<void> handleDocumentSigningAttachmentsToggle(
      BuildContext context, WidgetRef ref, int? workFlowId) async {
    // Make the method async
    if (workFlowId == null) {
      _notificationService.showErrorSnackBar('Workflow ID is missing');
      return;
    }

    try {
      state = state.copyWith(isLoading: true);

      final viewModel = ref.read(otherActionsPageProvider.notifier);
      // Wait for the async operation to complete
      await viewModel.getAllAttachments(context, workFlowId, ref, false);
    } catch (e) {
      _notificationService.showErrorSnackBar('Error loading attachments');
    } finally {
      // Only set loading to false after the async operation completes or fails
      if (mounted) {
        // Check if the state is still mounted
        state = state.copyWith(isLoading: false);
      }
    }
  }
}
