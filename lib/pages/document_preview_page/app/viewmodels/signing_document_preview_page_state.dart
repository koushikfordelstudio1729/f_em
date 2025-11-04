import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_signature_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/merging_document_entity.dart';

import '../../../all_envelopes/domain/entities/bulk_eign_my_signature_entity.dart';

class SigningDocumentPreviewPageState {
  final int currentDocumentIndex;
  final int currentParticipantIndex;
  final int currentPageIndex;
  final List<DraggableElementEntity> draggableElements;
  final double scrollOffset;
  final DraggableElementEntity? selectedElement;
  final bool eStampingEnabled;
  final List<MergeDocumentEntity> mergeDocuments;
  final EStampingEntity estampingEntity;
  final bool isLoading;
  final ESignatureEntity? activeSignature;
  final Map<String, ESignatureEntity> savedSignatures;
  final SigningStatus signingStatus;
  final bool isProceesNeverClicked;
  final BulkeSignMySignatureResponseEntity? entity;
  final String? eSignaturePin;

  SigningDocumentPreviewPageState({
    this.currentDocumentIndex = 0,
    this.currentParticipantIndex = 0,
    this.currentPageIndex = 0,
    this.draggableElements = const [],
    this.scrollOffset = 0,
    this.selectedElement,
    this.eStampingEnabled = false,
    this.mergeDocuments = const [],
    this.estampingEntity = const EStampingEntity(),
    this.isLoading = false,
    this.activeSignature,
    this.savedSignatures = const {},
    this.signingStatus = SigningStatus.notNeeded,
    this.isProceesNeverClicked = true,
    this.entity,
    this.eSignaturePin,
  });

  SigningDocumentPreviewPageState copyWith({
    int? currentDocumentIndex,
    int? currentParticipantIndex,
    int? currentPageIndex,
    List<DraggableElementEntity>? draggableElements,
    double? scrollOffset,
    DraggableElementEntity? selectedElement,
    bool? eStampingEnabled,
    List<MergeDocumentEntity>? mergeDocuments,
    EStampingEntity? estampingEntity,
    bool? isLoading,
    ESignatureEntity? activeSignature,
    Map<String, ESignatureEntity>? savedSignatures,
    SigningStatus? signingStatus,
    bool? isProceesNeverClicked,
    BulkeSignMySignatureResponseEntity? entity,
    String? eSignaturePin,
  }) {
    return SigningDocumentPreviewPageState(
      currentDocumentIndex: currentDocumentIndex ?? this.currentDocumentIndex,
      currentParticipantIndex:
          currentParticipantIndex ?? this.currentParticipantIndex,
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      draggableElements: draggableElements ?? this.draggableElements,
      scrollOffset: scrollOffset ?? this.scrollOffset,
      selectedElement: selectedElement ?? this.selectedElement,
      eStampingEnabled: eStampingEnabled ?? this.eStampingEnabled,
      mergeDocuments: mergeDocuments ?? this.mergeDocuments,
      estampingEntity: estampingEntity ?? this.estampingEntity,
      isLoading: isLoading ?? this.isLoading,
      activeSignature: activeSignature ?? this.activeSignature,
      savedSignatures: savedSignatures ?? this.savedSignatures,
      signingStatus: signingStatus ?? this.signingStatus,
      isProceesNeverClicked:
          isProceesNeverClicked ?? this.isProceesNeverClicked,
      entity: entity ?? this.entity,
      eSignaturePin: eSignaturePin ?? this.eSignaturePin,
    );
  }

  @override
  String toString() {
    return 'SigningDocumentPreviewPageState(currentDocumentIndex: $currentDocumentIndex, currentParticipantIndex: $currentParticipantIndex, currentPageIndex: $currentPageIndex, draggableElements: $draggableElements, scrollOffset: $scrollOffset, selectedElement: $selectedElement, eStampingEnabled: $eStampingEnabled, mergeDocuments: $mergeDocuments, estampingEntity: $estampingEntity, savedSignatures: $savedSignatures, signingStatus: $signingStatus, isProceesNeverClicked: $isProceesNeverClicked)';
  }
}
