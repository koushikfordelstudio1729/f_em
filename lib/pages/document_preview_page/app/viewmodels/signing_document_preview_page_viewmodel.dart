import 'dart:convert';
import 'dart:io';

import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/e_signature_widgets/estamping_webview.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/signature_type_bottomsheet_widget.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/v2_signature_widgets/aadhar_webview.dart';
import 'package:em_signer_flutter/commons/components/add_signature/app/view/widgets/v3_signature_widgets/v3_otp_bottomsheet.dart';
import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/get_sign_status_for_v2_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/viewmodel/envelope_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_request_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/ValidateOTPForeSignatureUsecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/forgot_e_signature_pin_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/merge_documents_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/set_e_signature_pin_usecase.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/domain/entities/pdf_page_data.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/add_initials_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/numeric_textbox_form_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/radio_button_checkbox_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/textbox_form_widget.dart';
import 'package:em_signer_flutter/commons/components/user_signing_details/app/views/signing_fields_widgets/upload_image_widget.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/envelope_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/participant_color_handler.dart';
import 'package:em_signer_flutter/commons/utils/position_utils.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/viewmodels/signing_document_preview_page_state.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/draggable_signing_placeholder_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/e_signature_pin_form.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/envelope_initiation_confirm_bottomsheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_step1_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/not_all_assigned_warning_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/review_initiation_form_bottomsheet.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/show_otp_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/signing_cta_bottomsheet_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/merging_document_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/signing_option_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_control_entity.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../commons/components/envelope/data/models/merge_document_dto.dart';
import '../../../all_envelopes/domain/usecases/bulk_init_esign_mysignature_usecase.dart';
import '../../../document_signing_page/app/providers/document_signing_page_provider.dart';
import '../../../document_signing_page/app/views/widgets/envelope_signed_bottomsheet.dart';
import '../../../home_page/app/providers/bottom_nav_provider.dart';

class SigningDocumentPreviewPageViewmodel
    extends StateNotifier<SigningDocumentPreviewPageState>
    with ResettableNotifier<SigningDocumentPreviewPageState> {
  final NotificationService _notificationService;
  final BulkInitEsignMysignatureUsecase _bulkInitEsignMysignatureUsecase;
  final GetSignStatusForV2Usecase _getSignStatusForV2Usecase;
  final MergeDocumentsUseCase _mergeDocumentsUseCase;
  final SetESignaturePinUsecase _setESignaturePinUsecase;
  final ForgotESignaturePinUsecase _forgotESignaturePinUsecase;
  final Validateotpforesignatureusecase _validateESignaturePinUsecase;

  static const int maxSizeInBytes = 15 * 1024 * 1024;
  static const int maxFileCount = 10;

  final Ref ref;
  final Utils _utils = Utils();

  SigningDocumentPreviewPageViewmodel(
    this.ref,
    this._notificationService,
    this._bulkInitEsignMysignatureUsecase,
    this._getSignStatusForV2Usecase,
    this._mergeDocumentsUseCase,
    this._setESignaturePinUsecase,
    this._forgotESignaturePinUsecase,
    this._validateESignaturePinUsecase,
  ) : super(SigningDocumentPreviewPageState());

  @override
  reset() {
    state = SigningDocumentPreviewPageState();
  }

  resetSigningStatus() {
    state = state.copyWith(signingStatus: SigningStatus.notNeeded);
  }

  GlobalEnvelopeViewModel get _globalEnvelopeViewModel =>
      ref.watch(globalEnvelopeProvider.notifier);

  EnvelopeEntity get envelope => _globalEnvelopeViewModel.state.envelope;

  Future<void> pickMergeDocumentWithoutProcessing(
      BuildContext context, WidgetRef ref) async {
    try {
      final pickedFiles =
          await _utils.pickDocumentsFromDevice(allowMultiple: false);
      if (pickedFiles.isNotEmpty) {
        final pickedFile = pickedFiles.first;

        // Check file extension
        final fileExtension = pickedFile.name.split('.').last.toLowerCase();
        if (fileExtension != 'pdf') {
          if (!context.mounted) return;
          _notificationService.showErrorSnackBar('Only PDF files are allowed');
          return;
        }

        // Check file size (5MB = 5 * 1024 * 1024 bytes)
        final file = File(pickedFile.path!);
        final fileSize = await file.length();
        if (fileSize > 5 * 1024 * 1024) {
          if (!context.mounted) return;
          _notificationService
              .showErrorSnackBar('Please select a file smaller than 5MB');
          return;
        }

        final fileDataBytes = await file.readAsBytes();
        final base64FileData = base64Encode(fileDataBytes);

        final document = EMDocumentEntity(
          documentId: pickedFile.name,
          title: pickedFile.name,
          status: 'ready',
          createdDate: DateTime.now(),
          fileData: base64FileData,
        );

        final mergeDocument = MergeDocumentEntity(
          document: document,
          documentIndex: ref.read(pdfViewerProvider).currentDocumentIndex,
          // insertBefore: true,
        );

        setMergeDocument(mergeDocument);
      }
    } catch (e) {
      if (!context.mounted) return;
      _notificationService
          .showErrorSnackBar('Error processing file: ${e.toString()}');
    }
  }

  void setMergeDocument(MergeDocumentEntity mergeDocument) {
    state = state.copyWith(mergeDocuments: [mergeDocument]);
  }

  void clearMergeDocument() {
    state = state.copyWith(mergeDocuments: []);
  }

  Future<void> addMergeDocuments(BuildContext context) async {
    state = state.copyWith(isLoading: true);
    if (state.mergeDocuments.isEmpty) return;

    try {
      final mergeDocument = state.mergeDocuments.first;
      final targetIndex = mergeDocument.documentIndex;
      final targetDocument = envelope.documents?[targetIndex];
      final targetDocumentId =
          envelope.uploadedDocuments[targetIndex].documentId!;

      final MergeDocumentRequestDto dto = MergeDocumentRequestDto(
        documentId: targetDocumentId,
        mergeDocumentList: [
          MergeDocumentDto(
            base64FileData: mergeDocument.document.fileData,
            documentName: mergeDocument.document.title,
          ),
        ],
      );

      final mergedBase64Data = await _mergeDocumentsUseCase.call(dto);

      final updatedTargetDocument = targetDocument!.copyWith(
        fileData: mergedBase64Data,
      );

      final updatedDocuments = [...?envelope.documents];
      updatedDocuments[targetIndex] = updatedTargetDocument;
      _globalEnvelopeViewModel.updateDocuments(updatedDocuments);
      _globalEnvelopeViewModel.markDocumentAsMerged(updatedTargetDocument);

      state = state.copyWith(
        mergeDocuments: [],
        isLoading: false,
      );

      ref.read(pdfViewerProvider.notifier).updateCurrentDocument(0);

      // Show success message
      if (context.mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          const SuccessSnackbarWidget(
            message: 'Documents merged successfully',
            isDismissible: true,
          ).createSnackBar(),
        );
      }
    } catch (e) {
      print('Error merging documents: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          ErrorSnackbarWidget(
            message: 'Failed to merge PDFs: ${e.toString()}',
            isDismissible: true,
          ).createSnackBar(),
        );
      }
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void updateCurrentParticipant(int newIndex) {
    state = state.copyWith(currentParticipantIndex: newIndex);
  }

  void enableEstamping() {
    addEstampingDetailsInEnvelope();
    state = state.copyWith(eStampingEnabled: true);
  }

  void disableEstamping() {
    removeEstampingDetailsInEnvelope();
    state = state.copyWith(eStampingEnabled: false);
  }

  void deselectElement() {
    state = state.copyWith(
      selectedElement: DraggableElementEntity(
        id: 'null',
        label: 'null',
        pageIndex: 0,
        position: const Offset(0, 0),
        size: const Size(0, 0),
        participant: ParticipantEntity(name: 'null'),
        type: PlaceholderType.signature,
        isFieldTypeChange: false,
      ),
    );
  }

  void selectElement(String elementId) {
    try {
      final elementToSelect = state.draggableElements.firstWhere(
        (element) => element.id == elementId,
      );

      // If clicking the same element that's already selected, deselect it
      if (state.selectedElement?.id == elementId) {
        deselectElement();
      } else {
        // Check if the selected element is a radio button
        if (elementToSelect.type == PlaceholderType.radio &&
            elementToSelect.groupName != null) {
          // Find all radio buttons in the same group
          final groupElements = state.draggableElements
              .where((element) =>
                  element.type == PlaceholderType.radio &&
                  element.groupName == elementToSelect.groupName)
              .toList();

          // Update all radio buttons in the group to be selected
          final updatedElements = state.draggableElements.map((element) {
            if (groupElements
                .any((groupElement) => groupElement.id == element.id)) {
              // This element is part of the radio group being selected
              return element.copyWith(
                selectedOptionIndex: element.id == elementId
                    ? element.selectedOptionIndex
                    : null, // Reset other radio buttons in the group
                isFieldTypeChange: false, // Ensure isFieldTypeChange is false
              );
            }
            return element;
          }).toList();

          state = state.copyWith(
            selectedElement: elementToSelect.copyWith(isFieldTypeChange: false),
            draggableElements: updatedElements,
          );
        } else {
          // For non-radio elements, just select the element
          state = state.copyWith(
            selectedElement: elementToSelect.copyWith(isFieldTypeChange: false),
          );
        }
      }
    } catch (e) {
      // If element is not found, deselect current element
      state = state.copyWith(selectedElement: null);
    }
  }

  void addDraggableWidget({
    required SigningOption signingOption,
    Offset? position,
    required GlobalKey documentPreviewPageKey,
    required WidgetRef ref,
  }) {
    final scrollOffset = ref.read(pdfViewerProvider).scrollOffset;
    Offset localPosition = Offset(100, (scrollOffset + 100));
    if (position != null) {
      final RenderBox renderBox = documentPreviewPageKey.currentContext!
          .findRenderObject() as RenderBox;
      localPosition = renderBox.globalToLocal(position);
    }

    // Initialize options for radio buttons and group names for both radio and checkbox
    List<String>? options;
    String? groupName;
    if (signingOption.type == PlaceholderType.radio) {
      options = ['Option 1', 'Option 2', 'Option 3']; // Default options
      groupName = 'radio_group_${DateTime.now().millisecondsSinceEpoch}';
    } else if (signingOption.type == PlaceholderType.checkbox) {
      groupName = 'checkbox_group_${DateTime.now().millisecondsSinceEpoch}';
    }

    final globalEnvelopeState = ref.read(globalEnvelopeProvider);
    final participant = globalEnvelopeState
        .envelope.participants?[state.currentParticipantIndex];

    final currentUser = ref.read(authProvider).user;
    final isCurrentUser = currentUser?.email == participant?.email;
    bool signatureNeeded = isSignatureNeeded(
        envelope.participants!, currentUser!.email!, envelope.workflowtype);

    Size getDefaultSize(PlaceholderType type) {
      switch (type) {
        case PlaceholderType.signature:
          if (isCurrentUser && signatureNeeded) {
            return const Size(54, 40);
          } else {
            return const Size(44, 40);
          }
        case PlaceholderType.qrCode:
        case PlaceholderType.photo:
        case PlaceholderType.stamp:
          return const Size(40, 40);
        case PlaceholderType.checkbox:
          return const Size(15, 15);
        case PlaceholderType.radio:
          return const Size(15, 15);
        case PlaceholderType.qrDisclaimer:
          return const Size(80, 12);
        default:
          return const Size(44, 12);
      }
    }

    final pdfState = ref.watch(pdfViewerProvider);

    final element = DraggableElementEntity(
      label: signingOption.name,
      pageIndex: pdfState.currentPageIndex,
      documentIndex: pdfState.currentDocumentIndex,
      id: '${signingOption.name}_${DateTime.now().millisecondsSinceEpoch}',
      position: localPosition,
      size: getDefaultSize(signingOption.type),
      participant: envelope.participants![state.currentParticipantIndex],
      type: signingOption.type,
      isChecked: signingOption.type == PlaceholderType.checkbox ? false : null,
      options: options,
      selectedOptionIndex:
          signingOption.type == PlaceholderType.radio ? 0 : null,
      groupName: groupName,
      documentId:
          envelope.uploadedDocuments[pdfState.currentDocumentIndex].documentId,
    );

    state = state.copyWith(
      draggableElements: [...state.draggableElements, element],
    );
  }

  void addExistingDraggableElement(DraggableElementEntity element) {
    state = state.copyWith(
      draggableElements: [...state.draggableElements, element],
    );
  }

  void deleteDraggableWidgetById(String id) {
    final updatedElements =
        state.draggableElements.where((element) => element.id != id).toList();

    // Check if the deleted element was selected
    if (state.selectedElement?.id == id) {
      state = state.copyWith(
          selectedElement: DraggableElementEntity(
        id: 'null',
        label: 'null',
        pageIndex: 0,
        position: const Offset(0, 0),
        size: const Size(0, 0),
        participant: ParticipantEntity(name: 'null'),
        type: PlaceholderType.signature,
      ));
    }

    state = state.copyWith(draggableElements: updatedElements);
  }

  List<Widget> buildDraggableWidgets({
    required TransformationController transformationController,
    required ValueNotifier<bool> scrollEnabled,
    required WidgetRef ref,
  }) {
    final pdfState = ref.watch(pdfViewerProvider);
    final currentUser = ref.read(authProvider).user;

    final envelope = ref.read(globalEnvelopeProvider).envelope;

    bool signatureNeeded = isSignatureNeeded(
        envelope.participants!, currentUser!.email!, envelope.workflowtype);

    return state.draggableElements.map((element) {
      return DraggableSigningPlaceholderWidget(
        key: ValueKey(element.id),
        element: element,
        scrollEnabled: scrollEnabled,
        transformationController: transformationController,
        totalPages: pdfState.totalPages,
        signatureNeeded: signatureNeeded,
      );
    }).toList();
  }

  void updateDraggableElements(List<DraggableElementEntity> elements) {
    state = state.copyWith(draggableElements: elements);
  }

  void updateDraggableElement({
    required DraggableElementEntity draggableElement,
    Offset? newPosition,
    Size? newSize,
    ParticipantEntity? participant,
    bool? isFieldTypeChange,
    PlaceholderType? type,
    bool? isBold,
    bool? isItalic,
    AlignmentType? alignment,
    String? font,
    int? fontSize,
    String? fontColor,
    String? caption,
    bool? isQrEnabled,
    bool? isMultiline,
    String? groupName,
    String? placeholder,
    String? tagName,
    List<String>? authenticationType, // Correct type
    List<String>? additionalVerification,
    List<String>? signatureTypes, // Correct type
    bool? isInvisible,
    String? data,
    int? selectedPage,
    bool? isMandetory,
    int? boxCount,
    int? maxLength,
    String? toolTip,
    String? validation,
    bool? isHybridQr,
    bool? isChecked,
    List<String>? options,
    int? selectedOptionIndex,
  }) {
    final updatedElements = state.draggableElements.map((element) {
      if (element.id == draggableElement.id) {
        var updatedElement = element.copyWith(
          position: newPosition ?? element.position,
          size: newSize ?? element.size,
          participant: participant ?? element.participant,
          type: type ?? element.type,
          isFieldTypeChange: isFieldTypeChange ?? element.isFieldTypeChange,
          isBold: isBold ?? element.isBold,
          isItalic: isItalic ?? element.isItalic,
          alignment: alignment ?? element.alignment,
          font: font ?? element.font,
          fontSize: fontSize ?? element.fontSize,
          fontColor: fontColor ?? element.fontColor,
          caption: caption ?? element.caption,
          isQrEnabled: isQrEnabled ?? element.isQrEnabled,
          isMultiline: isMultiline ?? element.isMultiline,
          groupName: groupName ?? element.groupName,
          placeholder: placeholder ?? element.placeholder,
          tagName: tagName ?? element.tagName,
          authenticationType:
              authenticationType ?? element.authenticationType, // Pass list
          additionalVerification:
              additionalVerification ?? element.additionalVerification,
          signatureTypes: signatureTypes ?? element.signatureTypes, // Pass list
          isInvisible: isInvisible ?? element.isInvisible,
          data: data ?? element.data,
          selectedPage: selectedPage ?? element.selectedPage,
          isMandetory: isMandetory ?? element.isMandetory,
          boxCount: boxCount ?? element.boxCount,
          maxLength: maxLength ?? element.maxLength,
          toolTip: toolTip ?? element.toolTip,
          validation: validation ?? element.validation,
          isHybridQr: isHybridQr ?? element.isHybridQr,
          isChecked: isChecked ?? element.isChecked,
          options: options ?? element.options,
          selectedOptionIndex:
              selectedOptionIndex ?? element.selectedOptionIndex,
        );

        if (state.selectedElement?.id == element.id) {
          state = state.copyWith(selectedElement: updatedElement);
        }
        if (signatureTypes != null && signatureTypes.isNotEmpty) {
          state = state.copyWith(selectedElement: updatedElement);
        }
        List<String>? signaturetypes = [];
        if (signatureTypes != null && signatureTypes.isNotEmpty) {
          if (signatureTypes.contains('eSignature')) {
            signaturetypes.add('3');
          } else if (signatureTypes.contains('Aadhaar based eSign v2')) {
            signaturetypes.add('12');
          } else if (signatureTypes
              .contains('PAN/Aadhaar KYC based eSign V3')) {
            signaturetypes.add('2');
          }
        }
        if (signaturetypes.isNotEmpty) {
          if (updatedElement.participant != null) {
            final updatedParticipant = updatedElement.participant!.copyWith(
              modeOfSignature: signaturetypes.join(' ,'),
            );
            updatedElement =
                updatedElement.copyWith(participant: updatedParticipant);
          }
        }

        return updatedElement;
      }
      return element;
    }).toList();

    state = state.copyWith(draggableElements: updatedElements);
  }

  void updateEstampingMode(EStampingModes mode) {
    state = state.copyWith(
      estampingEntity: state.estampingEntity.copyWith(mode: mode),
    );
  }

  void updateEstampingStateName(String stateName) {
    state = state.copyWith(
      estampingEntity: state.estampingEntity.copyWith(stateName: stateName),
    );
  }

  void updateEstampingDenomination(int denomination) {
    state = state.copyWith(
      estampingEntity:
          state.estampingEntity.copyWith(denomination: denomination),
    );
  }

  void updateEstampingAmount(String? amount) {
    state = state.copyWith(
      estampingEntity: state.estampingEntity.copyWith(amount: amount),
    );
  }

  void toggleshouldCollectFromParticipant() {
    state = state.copyWith(
      estampingEntity: state.estampingEntity.copyWith(
        shouldCollectFromParticipant:
            !state.estampingEntity.shouldCollectFromParticipant,
      ),
    );
  }

  void addEstampingDetailsInEnvelope() {
    _globalEnvelopeViewModel.addEStampingToEnvelope(state.estampingEntity);
  }

  void removeEstampingDetailsInEnvelope() {
    _globalEnvelopeViewModel.removeEStampingFromEnvelope();
    state = state.copyWith(estampingEntity: const EStampingEntity());
  }

  bool hasSignature(String id) {
    final signature = state.savedSignatures[id];
    return signature != null && signature.points.isNotEmpty;
  }

  updateSignatureStatus(SigningStatus status) {
    state = state.copyWith(signingStatus: status);
  }

  startLoader() {
    state = state.copyWith(isLoading: true);
  }

  stopLoader() {
    state = state.copyWith(isLoading: false);
  }

  // estamping envelope details
  void updateContract(ContractType contract) {
    _globalEnvelopeViewModel.updateContract(contract);
    print(envelope.contract);
  }

  void updateFirstPartyName(String firstPartyName) {
    if (firstPartyName == null || firstPartyName.isEmpty) {
      firstPartyName = ref.watch(authProvider).user!.name!;
    }
    _globalEnvelopeViewModel.updateFirstPartyName(firstPartyName);
    print(envelope.firstPartyName);
  }

  void updateSecondPartyName(String secondPartyName) {
    _globalEnvelopeViewModel.updateSecondPartyName(secondPartyName);
    print(envelope.secondPartyName);
  }

  void updateStateName(String stateCode) async {
    _globalEnvelopeViewModel.updateStateName(stateCode);
    await _globalEnvelopeViewModel.getArticleByState(stateCode);
    print(envelope.stateName);
  }

  void updateDescription(String description) {
    _globalEnvelopeViewModel.updateDescription(description);
    print(envelope.description);
  }

  void updateArticleCode(String articleCode, EMDocumentEntity document) {
    _globalEnvelopeViewModel.updateArticleCode(articleCode, document);
    print(envelope.documents?.first.articleCode);
  }

  void updateStampDutyAmount(
      String stampDutyAmount, EMDocumentEntity document) {
    _globalEnvelopeViewModel.updateStampDutyAmount(stampDutyAmount, document);
    print(envelope.documents?.first.stampDutyAmount);
  }

  void updateConsiderationPrice(String considerationPrice) {
    //_globalEnvelopeViewModel.updateConsiderationPrice(considerationPrice);
    print(envelope.documents?.first.considerationPrice);
  }

  /// Optional Settings Page

  void updateEnvelopeExpiry(String expiry) {
    _globalEnvelopeViewModel.updateEnvelopeExpiry(expiry);
    print(_globalEnvelopeViewModel.state.envelope.envelopeExpiry);
  }

  void updateWatermark(String watermark) {
    _globalEnvelopeViewModel.updateWatermark(watermark);
    print(_globalEnvelopeViewModel.state.envelope.watermark);
  }

  void updateReminders(String reminder) {
    print(reminder);
    _globalEnvelopeViewModel.updateReminders(reminder);
    print(_globalEnvelopeViewModel.state.envelope.reminder);
  }

  void updateLanguage(String language) {
    _globalEnvelopeViewModel.updateLanguage(language);
    print(_globalEnvelopeViewModel.state.envelope.language);
  }

  void updateAdditionalMessage(String additionalMessage) {
    _globalEnvelopeViewModel.updateAdditionalMessage(additionalMessage);
    print(_globalEnvelopeViewModel.state.envelope.additionalMessage);
  }

  void _addAttachments(List<EMDocumentEntity> documents) {
    _globalEnvelopeViewModel.addAttachments(documents);
  }

  void removeAttachment(EMDocumentEntity document) {
    _globalEnvelopeViewModel.removeAttachment(document);
  }

  void _updateAttachment(EMDocumentEntity updatedDocument) {
    final updatedDocuments =
        _globalEnvelopeViewModel.state.envelope.attachments.map((doc) {
      return doc.documentId == updatedDocument.documentId
          ? updatedDocument
          : doc;
    }).toList();
    _globalEnvelopeViewModel.updateAttachments(updatedDocuments);
  }

  void _updateProgressForFile(String documentId, double progress) {
    _globalEnvelopeViewModel.updateProgressMap(documentId, progress);
  }

  Future<void> _processPdfs(
      BuildContext context, List<PlatformFile> pickedFiles) async {
    for (PlatformFile pickedFile in pickedFiles) {
      final document = EMDocumentEntity(
        documentId: pickedFile.name,
        title: pickedFile.name,
        status: 'uploading',
        createdDate: DateTime.now(),
        fileData: '',
      );

      _addAttachments([document]);

      final File file = File(pickedFile.path!);
      int fileSize = file.lengthSync();
      int bytesRead = 0;
      List<int> fileBytes = [];

      final fileStream = file.openRead();

      await for (final chunk in fileStream) {
        fileBytes.addAll(chunk);
        bytesRead += chunk.length;
        double progress = bytesRead / fileSize;
        _updateProgressForFile(pickedFile.name, progress);
      }

      String base64File = base64Encode(fileBytes);

      final updatedDocument = document.copyWith(
        status: 'uploaded',
        fileData: base64File,
      );

      _updateAttachment(updatedDocument);
    }
  }

  void pickAndProcessAttachments(BuildContext context) async {
    List<PlatformFile> pickedFiles = await _utils.pickDocumentsFromDevice();
    if (pickedFiles.isEmpty) return;
    _processPdfs(context, pickedFiles);
  }

  handleV2Process(BuildContext context, WidgetRef ref) {
    if (ref.read(signatureProvider).showVisualAppearence) {
      print('showVisualAppearence');
      ref.read(signatureProvider.notifier).applySignature(
        context,
        (base64Data) {
          if (base64Data != null) {
            ref.read(userSignatureProvider.notifier).addSignature(base64Data);
          }
        },
        false,
      );
    } else {
      ref.read(signatureProvider.notifier).addV2Badge();
      context.pop();
    }

    ref.read(userSignatureProvider.notifier).setVersionToV2();
    updateSignatureStatus(SigningStatus.signed);
  }

  Future<bool> checkV2SignStatus(BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);

    try {
      final response = await _getSignStatusForV2Usecase.call(
          _globalEnvelopeViewModel
              .state.onlineFlexiFormResponse!.transactionNumber!);

      if (response.response.status!.toLowerCase() == "success") {
        return true;
      } else if ((response.response.errorMessage != null) &&
          response.response.status!.toLowerCase() != "success") {
        _notificationService
            .showErrorSnackBar(response.response.errorMessage ?? "");
        return false;
      } else {
        return false;
      }
    } catch (e) {
      _notificationService.showErrorSnackBar(e.toString());
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> openAadarVerificationView(BuildContext context, WidgetRef ref,
      InitiateEnvelopeResponseEntity response) async {
    print('Redirect URL: ${response.redirectUrl!}');

    String cleanRedirectUrl = Utils.cleanUrl(response.redirectUrl!);
    print('Clean Redirect URL: $cleanRedirectUrl');

    try {
      final NavigatorState navigator = Navigator.of(context);
      final ScaffoldMessengerState scaffoldMessenger =
          ScaffoldMessenger.of(context);

      await AadharWebView.show(
        context,
        cleanRedirectUrl,
        onComplete: (success) async {
          state = state.copyWith(isLoading: true);
          final isSuccess = await Future.delayed(const Duration(seconds: 2),
              () => checkV2SignStatus(context, ref));

          if (isSuccess) {
            print('success');

            // Only show success message if the context is still mounted
            if (navigator.mounted) {
              // Use a post-frame callback to ensure the widget tree is in a stable state
              WidgetsBinding.instance.addPostFrameCallback((_) {
                scaffoldMessenger.showSnackBar(
                  const SuccessSnackbarWidget(
                    message: 'Aadhaar signing completed successfully',
                    isDismissible: true,
                  ).createSnackBar(),
                );
              });

              // Handle success navigation after the snackbar
              handleEnvelopeInitiationSuccess(
                  navigator.context, ref, getInitiationType(response));
            }
          } else {
            if (navigator.mounted) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                scaffoldMessenger.showSnackBar(
                  const ErrorSnackbarWidget(
                    message: 'Aadhaar verification failed, please try again',
                    isDismissible: true,
                  ).createSnackBar(),
                );
              });
            }
          }
          state = state.copyWith(isLoading: false);
        },
      );
    } catch (e) {
      print('Error initiating flexi esign: $e');
      if (context.mounted) {
        _notificationService.showErrorSnackBar(e.toString());
      }
    }
  }

  Future<void> initBulkeSignMySignature(BuildContext context,
      List<Map<String, dynamic>> workflowDetails, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);
      final bulkesignmysignatureentity =
          await _bulkInitEsignMysignatureUsecase.call(workflowDetails);

      if (bulkesignmysignatureentity.isSuccess) {
        state = state.copyWith(
            isLoading: false, entity: bulkesignmysignatureentity);
        openCustomBottomSheet(
          context: context,
          isFlexible: false,
          child: V3OtpBottomsheet(
              flowType: FlowType.bulkSignFlow,
              isBulkSign: true,
              workflowDetails: workflowDetails,
              entity: bulkesignmysignatureentity),
        );
      } else {
        Navigator.pop(context);

        final errorSnackbar = ErrorSnackbarWidget(
          message: state.entity!.messages![0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      Navigator.pop(context);
      state = state.copyWith(isLoading: false);
      final errorSnackbar = ErrorSnackbarWidget(
        message: 'Something went wrong, please try again',
        duration: const Duration(seconds: 4),
      );
      ScaffoldMessenger.of(context)
          .showSnackBar(errorSnackbar.createSnackBar());
    }
  }

  Future<void> handleV3Process(BuildContext context, WidgetRef ref) async {
    if (ref.read(signatureProvider).showVisualAppearence) {
      print('showVisualAppearence');
      ref.read(signatureProvider.notifier).applySignature(
        context,
        (base64Data) {
          if (base64Data != null) {
            ref.read(userSignatureProvider.notifier).addSignature(base64Data);
          }
        },
        false,
      );
    } else {
      ref.read(signatureProvider.notifier).addV3Badge();
      context.pop();
    }

    ref.read(userSignatureProvider.notifier).setVersionToV3();
    updateSignatureStatus(SigningStatus.signed);
  }

  InitiationType getInitiationType(InitiateEnvelopeResponseEntity response) {
    if (response.messages.isEmpty) return InitiationType.signing;

    if (response.messages.first.contains('signed')) {
      if (response.messages.first.contains('initiated')) {
        return InitiationType.initiationAndSigning;
      } else {
        return InitiationType.signing;
      }
    } else if (response.messages.first.contains('reviewed')) {
      if (response.messages.first.contains('initiated')) {
        return InitiationType.initiationAndReviewing;
      } else {
        return InitiationType.reviewing;
      }
    } else {
      return InitiationType.initiation;
    }
  }

  Future handleInitiateEnvelopeResponse(
    InitiateEnvelopeResponseEntity response,
    WidgetRef ref,
    BuildContext context,
  ) async {
    final userSignatureState = ref.watch(userSignatureProvider);

    if (response.url != null &&
        response.messages.first.contains("URL successfully generated")) {
      handleEstampUrl(response.url!, context, ref);
    } else {
      if (userSignatureState.version == SignatureType.eSignature) {
        handleEnvelopeInitiationSuccess(
          context,
          ref,
          response.messages.isNotEmpty
              ? getInitiationType(response)
              : InitiationType.initiation,
        );
      } else if (userSignatureState.version == SignatureType.v2) {
        openAadarVerificationView(context, ref, response);
      } else if (userSignatureState.version == SignatureType.v3) {
        onToV3(context);
      }
    }
  }

  Future<void> handleEstampUrl(
      String url, BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    _notificationService.showSuccessSnackBar('Redirecting to eStamping....');

    try {
      await EstampingWebview.show(
        context,
        url,
        onComplete: (success) async {
          if (success) {
            _notificationService
                .showSuccessSnackBar('Stamping completed successfully');

            ref.read(homePageProvider.notifier).reinitialize(ref);

            ref.invalidate(documentSigningPageProvider);
            ref.invalidate(signatureProvider);
            ref.invalidate(userSignatureProvider);
            ref.read(bottomNavProvider).onHomePressed(context);

            // handleEnvelopeInitiationSuccess(
            //     context, ref, InitiationType.signing);
          } else {
            _notificationService
                .showErrorSnackBar('EStamping failed! please try again.');
          }
        },
      );
    } catch (e) {
      print('Error handling stamp url: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> initiateEnvelope(BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      print('Initiating envelope.....');
      final response = await _globalEnvelopeViewModel.initiateEnvelope(
        ref,
        state.draggableElements,
        context,
      );

      print('Response - $response');
      if (response.isSuccess) {
        await handleInitiateEnvelopeResponse(response, ref, context);
      } else {
        _notificationService
            .showErrorSnackBar('Failed to Initiate envelope, please try again');
      }
    } on CustomException catch (e) {
      print('CustomError initiating envelope: $e');
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      print('Error initiating envelope: $e');
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      print('State - $state');

      state = state.copyWith(
        isLoading: false,
        signingStatus: SigningStatus.notNeeded,
      );
      ref.read(homePageProvider.notifier).reinitialize(ref);
      ParticipantColorManager.resetColors();
    }
  }

  handleEnvelopeInitiationSuccess(
    BuildContext context,
    WidgetRef ref,
    InitiationType initiationType,
  ) async {
    ref.read(signatureProvider.notifier).reset();
    ref.read(globalEnvelopeProvider.notifier).reset();
    ref.read(docInitiationPageProvider.notifier).reset();
    ref.read(signatureProvider.notifier).reset();
    ref.read(userSignatureProvider.notifier).reset();
    reset();

    openCustomBottomSheet(
      context: context,
      enableSwipeDownToClose: true,
      enableTapToClose: true,
      child: EnvelopeInitiationConfirmBottomsheet(
        initiationType: initiationType,
      ),
    );
  }

  Future<bool> checkAllSignersAssigned(WidgetRef ref) async {
    final envelope = ref.watch(globalEnvelopeProvider).envelope;
    final participants = envelope.participants ?? [];
    final draggableElements = state.draggableElements;

    final signers = participants
        .where((participant) => participant.role == ParticipantRole.signer)
        .toList();

    if (signers.isEmpty) {
      return true;
    }

    for (final signer in signers) {
      final hasElement = draggableElements.any((element) =>
          element.participant!.subscriberId == signer.subscriberId &&
          element.type == PlaceholderType.signature);

      if (!hasElement) {
        return false;
      }
    }
    return true;
  }

  void showNotAllSignersAssignedWarning(
      BuildContext context, WidgetRef ref) async {
    final allSignersAssigned = await checkAllSignersAssigned(ref);
    print('All signers assigned - $allSignersAssigned');
    if (!allSignersAssigned) {
      openCustomBottomSheet(
        context: context,
        child: const NotAllAssignedWarningWidget(),
      );
    } else {
      handlePreviewProceedClick(context, ref);
    }
  }

  void convertSignersToReviewers(BuildContext context, WidgetRef ref) {
    final envelopeState = ref.watch(globalEnvelopeProvider);
    final envelopeViewModel = ref.read(globalEnvelopeProvider.notifier);
    final envelope = envelopeState.envelope;
    final participants =
        List<ParticipantEntity>.from(envelope.participants ?? []);
    final draggableElements = state.draggableElements;

    // Find all signers
    final signers = participants
        .where((participant) => participant.role == ParticipantRole.signer)
        .toList();

    if (signers.isEmpty) {
      return;
    }

    bool hasChanges = false;

    // Check each signer
    for (final signer in signers) {
      final hasSignature = draggableElements.any((element) =>
          element.participant!.email == signer.email &&
          element.type == PlaceholderType.signature);

      // If signer doesn't have a signature, convert to reviewer
      if (!hasSignature) {
        final index = participants.indexWhere((p) => p.email == signer.email);
        if (index != -1) {
          participants[index] = ParticipantEntity(
            email: participants[index].email,
            role: ParticipantRole.reviewer,
            name: participants[index].name,
            backgroundColor: participants[index].backgroundColor,
            borderColor: participants[index].borderColor,
            subscriberId: participants[index].subscriberId,
            profileDetailsEntity: participants[index].profileDetailsEntity,
            mobile: participants[index].mobile,
            docType: participants[index].docType,
            panNumber: participants[index].panNumber,
            dateOfBirth: participants[index].dateOfBirth,
            emailIdPreference: participants[index].emailIdPreference,
            signingFlowType: participants[index].signingFlowType,
            isExternal: participants[index].isExternal,
            partyConstitution: participants[index].partyConstitution,
            isCreateEnvelope: participants[index].isCreateEnvelope,
            isAdmin: participants[index].isAdmin,
            parentId: participants[index].parentId,
            isBiometricEnable: participants[index].isBiometricEnable,
            permissionId: participants[index].permissionId,
            isHsmEnabled: participants[index].isHsmEnabled,
            isAzureKeyVaultEnabled: participants[index].isAzureKeyVaultEnabled,
            userImage: participants[index].userImage,
            token: participants[index].token,
            geofencingDetails: participants[index].geofencingDetails,
            dataRegions: participants[index].dataRegions,
          );
          hasChanges = true;
        }
      }
    }

    // Only update if there were changes
    if (hasChanges) {
      envelopeViewModel.updateParticipants(participants);
    }
  }

  bool isSignatureNeeded(List<ParticipantEntity> participants,
      String currentUserEmail, WorkflowType workflowType) {
    // Step 1: Check if current user is in participants list
    bool isCurrentUserInList = participants
        .any((participant) => participant.email == currentUserEmail);

    if (!isCurrentUserInList || state.eStampingEnabled) {
      return false;
    }

    // Step 2: Get current user's index
    int currentUserIndex = participants
        .indexWhere((participant) => participant.email == currentUserEmail);

    // Get current user's participant object
    ParticipantEntity currentUserParticipant = participants[currentUserIndex];

    // Step 3: Apply signing rules

    // Rule 1: If current user is first participant
    if (currentUserIndex == 0 ||
        workflowType == WorkflowType.parallel ||
        participants.every((p) => p.signingFlowType == WorkflowType.parallel)) {
      return true;
    }

    // Rule 2: If current user has series workflow
    if ((currentUserParticipant.signingFlowType == WorkflowType.series) &&
        currentUserIndex > 0) {
      return false;
    }

    // Rule 3: Check previous participants workflow types
    bool allPreviousAreParallel = participants
        .sublist(0, currentUserIndex)
        .every((participant) =>
            participant.signingFlowType == WorkflowType.parallel);

    return allPreviousAreParallel &&
        currentUserParticipant.signingFlowType == WorkflowType.parallel;
  }

  void handlePreviewProceedClick(BuildContext context, WidgetRef ref) async {
    final currentUser =
        ref.watch(authProvider.notifier).currentUser ?? UserEntity();
    // First check for mandatory fields
    bool hasMissingMandatoryFields = false;
    String errorMessage = '';

    for (var element in state.draggableElements) {
      if (element.isMandetory == true &&
          element.participant!.email == currentUser.email) {
        if (element.type == PlaceholderType.textbox &&
            (element.data == null || element.data!.isEmpty)) {
          hasMissingMandatoryFields = true;
          errorMessage = 'Please fill in all mandatory textboxes';
          break;
        } else if (element.type == PlaceholderType.checkbox &&
            (element.isChecked == null || element.isChecked == false)) {
          hasMissingMandatoryFields = true;
          errorMessage = 'Please check all mandatory checkboxes';
          break;
        }
      }
    }

    if (hasMissingMandatoryFields) {
      _notificationService.showErrorSnackBar(errorMessage,
          margin: EdgeInsets.fromLTRB(
              16, 16, 16, MediaQuery.of(context).size.height * 0.1));
      return;
    }

    print('Status - ${state.signingStatus}');

    final envelope = ref.watch(globalEnvelopeProvider).envelope;

    // print('Envelope workflow type - ${envelope.workflowtype}');

    for (var participant in envelope.participants!) {
      print('Participant email - ${participant.email}');
    }
    // print('Envelope participants - ${envelope.participants}');
    print('Current user email - ${currentUser.email}');

    bool hasCurrentParticipantPlaceholder = state.draggableElements
        .any((element) => element.participant!.email == currentUser.email);

    bool hasSignaturePlaceholder = state.draggableElements.any((element) =>
        element.participant!.email == currentUser.email &&
        element.type == PlaceholderType.signature);

    bool signatureNeeded = isSignatureNeeded(
        envelope.participants!, currentUser.email!, envelope.workflowtype);

    if (signatureNeeded && state.signingStatus == SigningStatus.notNeeded) {
      state = state.copyWith(signingStatus: SigningStatus.pending);
    }

    if (!signatureNeeded) {
      state = state.copyWith(signingStatus: SigningStatus.notNeeded);
    }

    switch (state.signingStatus) {
      case SigningStatus.notNeeded:
        print('signatures not needed');
        break;
      case SigningStatus.pending:
        if (hasSignaturePlaceholder) {
          openCustomBottomSheet(
            context: context,
            child: const SignEnvelopeBottomSheet(),
          );
        } else {
          openCustomBottomSheet(
            context: context,
            child: const ReviewInitiationFormBottomsheet(),
          );
        }
        return;
      case SigningStatus.processing:
        if (ref.watch(userSignatureProvider).v2OrV3Enabled) {
          print('handling v2 and v3 signatures');
          if (ref.watch(userSignatureProvider).version == SignatureType.v3) {
            // onToV3(context);
            print('handling v3 signatures');
          }
        }
        return;
      case SigningStatus.signed:
        print('Signatures handled');
        break;
    }

    if (state.eStampingEnabled) {
      state = state.copyWith(isLoading: true);
      await ref.read(globalEnvelopeProvider.notifier).getStateNames();
      state = state.copyWith(isLoading: false);
      context.pushNamed('EstampingEnvelopeDetailsPage');
      return;
    }

    // redirect to Optional Settings Page
    context.pushNamed('OptionalSettingsPage');
  }

  void validateOTPForeSignaturePIN(
      BuildContext context, String otp, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _validateESignaturePinUsecase.call(otp);
      if (response) {
        Navigator.pop(context);
        openCustomBottomSheet(
          context: context,
          child: const ESignaturePinForm(
            isValidating: false,
          ),
        );
      } else {
        Navigator.pop(context);
        _notificationService.showErrorSnackBar('Invalid OTP');
      }
    } on CustomException catch (e) {
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void handleInitialeEnvelopeClick(BuildContext context, WidgetRef ref) async {
    final currentUser = ref.read(authProvider).user!;
    final userSignatureState = ref.read(userSignatureProvider);
    final envelopeState = ref.read(globalEnvelopeProvider);

    final signatureNeeded = isSignatureNeeded(
        envelope.participants!, currentUser.email!, envelope.workflowtype);

    print('signatureNeeded: $signatureNeeded');

    if (signatureNeeded &&
        (currentUser.isPINRequired) &&
        userSignatureState.version == SignatureType.eSignature) {
      if (currentUser.iseSignaturePINSet) {
        openCustomBottomSheet(
          context: context,
          child: const ESignaturePinForm(
            isValidating: true,
          ),
        );
      } else {
        openCustomBottomSheet(
          context: context,
          child: const ESignaturePinForm(
            isValidating: false,
          ),
        );
      }
    } else {
      await initiateEnvelope(context, ref);
    }
  }

  handleEsignaturePinValidation(
      String pin, BuildContext context, WidgetRef ref) async {
    updateESignaturePin(pin);
    await initiateEnvelope(context, ref);
  }

  handleForgotPIN(BuildContext context, WidgetRef ref) async {
    state = state.copyWith(isLoading: true);
    try {
      final response = await _forgotESignaturePinUsecase.call();

      if (response.isSuccess) {
        ScaffoldMessenger.of(context).showSnackBar(
            SuccessSnackbarWidget(message: response.messages[0])
                .createSnackBar());
        openCustomBottomSheet(
            context: context, child: ShowEnterOTPWidget(isValidating: false));
      } else {
        _notificationService.showErrorSnackBar(
            'Something went wrong at server!. Please try again.');
      }
    } on CustomException catch (e) {
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  handleSetEsignaturePin(
      String pin, BuildContext context, WidgetRef ref) async {
    final authNotifier = ref.read(authProvider.notifier);

    state = state.copyWith(isLoading: true);
    try {
      final response = await _setESignaturePinUsecase.call(pin);
      authNotifier.updateIsESignaturePinSet(response);
      if (response) {
        openCustomBottomSheet(
          context: context,
          child: const ESignaturePinForm(
            isValidating: true,
          ),
        );
      } else {
        _notificationService
            .showErrorSnackBar('Could not set eSignature pin! try again.');
      }
    } on CustomException catch (e) {
      _notificationService.showErrorSnackBar(e.message);
    } catch (e) {
      _notificationService.showErrorSnackBar(e.toString());
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void updateESignaturePin(String pin) {
    state = state.copyWith(eSignaturePin: pin);
  }

  void onToV3(BuildContext context) {
    print('opening V3 otp bottomsheet');
    openCustomBottomSheet(
      context: context,
      isFlexible: false,
      child: const V3OtpBottomsheet(
        flowType: FlowType.initiationFlow,
      ),
    );
  }

  void _updateFieldData(String value, DraggableElementEntity element) {
    final updatedElements = state.draggableElements.map((e) {
      if (e.id == element.id) {
        return element.copyWith(data: value);
      }
      return e;
    }).toList();

    state = state.copyWith(draggableElements: updatedElements);
  }

  void handleSignatureField(
      BuildContext context, DraggableElementEntity element) {
    openCustomBottomSheet(
      context: context,
      child: const SignatureTypeBottomSheet(
        flowType: FlowType.initiationFlow,
      ),
    );
  }

  void handleInitialsField(
      BuildContext context, DraggableElementEntity element) {
    openCustomBottomSheet(
      context: context,
      child: const AddInitialsWidget(),
    );
  }

  void handleTextboxField(
    BuildContext context,
    DraggableElementEntity element, {
    bool isTextbox = false,
  }) {
    final currentUser = ref.read(authProvider).user;

    // fallback to the user's profile value if there's no existing element.data
    final fallback = element.type == PlaceholderType.designation
        ? currentUser?.profileDetailsEntity?.designation ?? ''
        : element.type == PlaceholderType.department
            ? currentUser?.profileDetailsEntity?.department ?? ''
            : '';

    // raw is either the element.data (if nonblank) or our fallback
    final raw = (element.data != null && element.data!.isNotEmpty)
        ? element.data!
        : fallback;

    // capitalize first letter
    final initial =
        raw.isNotEmpty ? raw[0].toUpperCase() + raw.substring(1) : '';

    print("raw: $raw");

    // the label for the field
    final label =
        isTextbox ? 'Textbox' : element.type.toString().split('.').last;

    // capitalized hint, no toLowerCase
    final hint = 'Enter $label';

    openCustomBottomSheet(
      context: context,
      child: TextboxFormWidget(
        key: UniqueKey(), // ← force fresh state
        isTextbox: isTextbox,
        label: label[0].toUpperCase() +
            label.substring(1).toLowerCase(), // e.g. "Department"
        initialText: initial, // e.g. "Finance" or "Sales"
        hintText: hint, // e.g. "Enter Department"
        onApplyPressed: (value) {
          // re-capitalize what the user types
          final formatted = value.isNotEmpty
              ? value[0].toUpperCase() + value.substring(1)
              : '';
          _updateFieldData(formatted, element);
          Navigator.pop(context);
        },
      ),
    );
  }

  void handleCheckboxField(DraggableElementEntity element) {
    final updatedElements = state.draggableElements.map((e) {
      if (e.id == element.id) {
        return e.copyWith(
            isChecked: !(e.isChecked ??
                false)); // Toggle based on the actual value of e.isChecked
      }
      return e;
    }).toList();

    state = state.copyWith(draggableElements: updatedElements);
  }

  void handleRadioField(DraggableElementEntity element, BuildContext context) {
    // Get all elements with the same group name
    final groupElements = state.draggableElements
        .where((e) => e.groupName == element.groupName)
        .toList();

    // Extract options from the group elements
    final options = groupElements
        .map((e) => e.caption != null && e.caption!.isNotEmpty
            ? e.caption!
            : 'Option ${groupElements.indexOf(e) + 1}')
        .toList();

    // Find currently selected option index if any
    String? selectedOption;
    if (element.selectedOptionIndex != null &&
        element.selectedOptionIndex! >= 0 &&
        element.selectedOptionIndex! < options.length) {
      selectedOption = options[element.selectedOptionIndex!];
    }

    // Show bottom sheet with radio options
    openCustomBottomSheet(
      context: context,
      child: RadioButtonCheckboxWidget(
        options: options,
        selectedOption: selectedOption,
        onApply: (selected) {
          // Find the selected index of the clicked option
          final selectedIndex = options.indexOf(selected);

          // Update all elements in the draggable elements list
          final updatedElements = state.draggableElements.map((e) {
            // Only modify elements that are part of this radio group
            if (element.groupName != null &&
                e.groupName == element.groupName &&
                e.type == PlaceholderType.radio) {
              return e.copyWith(
                selectedOptionIndex: options.indexOf(selected),
                isChecked: options.indexOf(selected) ==
                    options.indexOf(
                        e.caption ?? 'Option ${groupElements.indexOf(e) + 1}'),
              );
            }
            // Return other elements unchanged
            return e;
          }).toList();

          // Update the state with the modified elements
          state = state.copyWith(draggableElements: updatedElements);
        },
      ),
    );
  }

  void handlePhotoOrStampField(
      BuildContext context, DraggableElementEntity element) {
    openCustomBottomSheet(
      context: context,
      child: UploadImageWidget(
        label: element.type == PlaceholderType.photo
            ? 'Upload Photo'
            : 'Company stamp',
        onUploadClick: (value) {
          _updateFieldData(value, element);
          Navigator.pop(context);
        },
      ),
    );
  }

  void handleNumericField(
      BuildContext context, DraggableElementEntity element) {
    final bool isMobileNumber = element.type == PlaceholderType.mobile;
    openCustomBottomSheet(
      context: context,
      child: NumericTextboxFormWidget(
        label: isMobileNumber ? 'Mobile number' : 'Identification number',
        initialText: element.data ?? '',
        hintText:
            isMobileNumber ? 'Enter mobile number' : 'Eg: 234567865432111',
        isMobileNumber: isMobileNumber,
        onApplyPressed: (value) {
          _updateFieldData(value, element);
          deselectElement();
          Navigator.pop(context);
        },
      ),
    );
  }

  void handleControlClick(
      BuildContext context, DraggableElementEntity element, WidgetRef ref) {
    switch (element.type) {
      case PlaceholderType.signature:
        handleSignatureField(context, element);
        break;

      case PlaceholderType.textbox:
        handleTextboxField(context, element, isTextbox: true);
        break;

      case PlaceholderType.checkbox:
        handleCheckboxField(element);
        break;

      case PlaceholderType.radio:
        handleRadioField(element, context);
        break;

      case PlaceholderType.photo:
      case PlaceholderType.stamp:
        handlePhotoOrStampField(context, element);
        break;

      case PlaceholderType.designation:
      case PlaceholderType.department:
        handleTextboxField(context, element);
        break;

      case PlaceholderType.mobile:
      case PlaceholderType.idNumber:
        handleNumericField(context, element);
        break;

      case PlaceholderType.initials:
        handleInitialsField(context, element);
        break;
      case PlaceholderType.name:
        handleNameField(context, element, ref);
        break;
      case PlaceholderType.email:
        handleEmailField(context, element, ref);
        break;
      default:
        break;
    }
  }

  void handleNameField(
      BuildContext context, DraggableElementEntity element, WidgetRef ref) {
    final currentUser = ref.read(authProvider).user;
    openCustomBottomSheet(
      context: context,
      child: TextboxFormWidget(
        label: 'Name',
        initialText: element.data ?? currentUser?.name ?? '',
        hintText: 'Enter name',
        onApplyPressed: (value) {
          _updateFieldData(value, element);
          Navigator.pop(context);
        },
      ),
    );
  }

  void handleEmailField(
      BuildContext context, DraggableElementEntity element, WidgetRef ref) {
    final currentUser = ref.read(authProvider).user;

    openCustomBottomSheet(
      context: context,
      child: TextboxFormWidget(
        label: 'Email',
        initialText: element.data ?? currentUser?.email ?? '',
        hintText: 'Enter email',
        onApplyPressed: (value) {
          _updateFieldData(value, element);
          Navigator.pop(context);
        },
      ),
    );
  }

  Future<bool> saveAsDraft(WidgetRef ref, BuildContext context) async {
    state = state.copyWith(isLoading: true);

    try {
      final response = await _globalEnvelopeViewModel.saveAsDraft(
        ref: ref,
        context: context,
        draggableElements: state.draggableElements,
      );

      if (response.isSuccess) {
        ref.read(pdfViewerProvider.notifier).updateCurrentDocument(0);
        ref.read(homePageProvider.notifier).reinitialize(ref);

        _notificationService.showSuccessSnackBar('Envelope saved as draft');
        return true;
      } else {
        _notificationService.showErrorSnackBar(
            'Failed to save envelope as draft, please try again');
        return false;
      }
    } catch (e) {
      print('Error saving draft: $e');
      _notificationService.showErrorSnackBar(e.toString());
      return false;
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> discardEnvelope() async {
    state = state.copyWith(isLoading: true);
    try {
      await _globalEnvelopeViewModel.discardEnvelope();
    } catch (e) {
      print('Error discarding documents in DocInitiationPageViewModel: $e');
      // Handle error appropriately
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<bool> setDraftsData(
      WidgetRef ref, BuildContext context, int documentId) async {
    state = state.copyWith(isLoading: true);
    final globalEnvelopeState = ref.read(globalEnvelopeProvider);

    try {
      List<SigningControlEntity> draftsDetails = await _globalEnvelopeViewModel
          .getDraftsDetails(documentId, shouldAddParticipants: false);

      // Get all participants including both real and dummy ones
      final allParticipants = globalEnvelopeState.envelope.participants ?? [];

      // Check if we have any dummy participants that need real assignments
      final hasDummyParticipants =
          globalEnvelopeState.emptyDraftParticipants.isNotEmpty;

      final draggableElements = draftsDetails
          .where((draft) =>
              draft.controlId > 0 &&
              draft.left > 0 &&
              draft.top > 0 &&
              draft.width > 0 &&
              draft.height > 0)
          .map((element) {
        ParticipantEntity participant;

        try {
          if (element.assignedSubscriberId != null &&
              element.assignedSubscriberId!.isNotEmpty) {
            final subscriberId = int.parse(element.assignedSubscriberId!);
            participant = allParticipants
                .firstWhere((p) => p.subscriberId == subscriberId);
          } else {
            participant = allParticipants
                .firstWhere((p) => p.subscriberId == element.assignedTo);
          }
        } catch (e) {
          // If not found, log a warning and use a default
          print(
              'Warning: No matching participant found for element. Using first available.');
          participant = allParticipants.first;
        }

        final pdfState = ref.read(pdfViewerProvider);

        // Find document index based on documentId
        int? documentIndex = ref
            .read(globalEnvelopeProvider)
            .envelope
            .uploadedDocuments
            .indexWhere((doc) => doc.documentId == element.documentId);
        if (documentIndex == -1) documentIndex = null;

        final safeContainerWidth =
            pdfState.containerWidth >= MediaQuery.of(context).size.width
                ? pdfState.containerWidth
                : MediaQuery.of(context).size.width;

        final uiCoords = PositionUtils.apiToUiCoordinates(
          apiCoordinates: ApiCoordinates(
            top: element.top,
            left: element.left,
            width: element.width,
            height: element.height,
          ),
          originalPageSize: PositionUtils.defaultPageSize,
          containerWidth: safeContainerWidth,
        );

        return DraggableElementEntity(
          id: '${element.dataId}_${element.documentId}_${element.assignedTo}',
          label: element.placeHolder ?? '',
          pageIndex: element.pageNo - 1,
          dataControlId: element.dataControlId,
          position: uiCoords.position,
          size: uiCoords.size,
          participant: participant,
          type: PlaceholderTypeExtension.getControlType(
              element.controlId, element.placeHolder),
          groupName: element.groupName,
          documentId: element.documentId,
          isMandetory: element.isMandatory == 1 ? true : false,
          isMultiline: element.multiLine,
          documentIndex: documentIndex,
        );
      }).toList();

      state = state.copyWith(
        draggableElements: draggableElements,
        isLoading: false,
      );

      if (hasDummyParticipants) {
        return false;
      }

      return true;
    } catch (e) {
      print('Error loading drafts: $e');
      state = state.copyWith(isLoading: false);
      return false;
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
    for (var control in state.draggableElements) {
      print(
          'Control: docIndex=${control.documentIndex}, pageIndex=${control.pageIndex}');
    }

    final updatedControls = state.draggableElements.map((control) {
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

    state = state.copyWith(draggableElements: updatedControls);
    print('\n=== RESCALE END ===\n');
  }

  //loan details updation
  void updateLoanNo(String? loanNo) {
    _globalEnvelopeViewModel.updateLoanNo(loanNo);
  }

  void updateSanctionNo(String? sanctionNo) {
    _globalEnvelopeViewModel.updateSanctionNo(sanctionNo);
  }

  void updateRegistrationType(String? registrationType) {
    _globalEnvelopeViewModel.updateRegistrationType(registrationType);
  }

  void updateInstallmentAmount(String? installmentAmount) {
    _globalEnvelopeViewModel.updateInstallmentAmount(installmentAmount);
  }

  void updateSanctionAmount(String? sanctionAmount) {
    _globalEnvelopeViewModel.updateSanctionAmount(sanctionAmount);
  }

  void updateSanctionDate(DateTime? sanctionDate) {
    _globalEnvelopeViewModel.updateSanctionDate(sanctionDate);
  }

  void updateRateOfInterest(String? rateOfInterest) {
    _globalEnvelopeViewModel.updateRateOfInterest(rateOfInterest);
  }

  void updateAccountStatus(String? accountStatus) {
    _globalEnvelopeViewModel.updateAccountStatus(accountStatus);
  }

  void updateFundingStatus(String? fundingStatus) {
    _globalEnvelopeViewModel.updateFundingStatus(fundingStatus);
  }

  void updateLoanTenure(String? loanTenure) {
    _globalEnvelopeViewModel.updateLoanTenure(loanTenure);
  }

  void updateFacilityNameOfTheLoan(String? facilityNameOfTheLoan) {
    _globalEnvelopeViewModel.updateFacilityNameOfTheLoan(facilityNameOfTheLoan);
  }

  void updateCreditSubType(String? creditSubType) {
    _globalEnvelopeViewModel.updateCreditSubType(creditSubType);
  }
}
