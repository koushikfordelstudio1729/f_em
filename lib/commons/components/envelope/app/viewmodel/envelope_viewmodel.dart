import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/viewmodel/envelope_state.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/datasource/envelope_datasource.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/document_upload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/initiate_envelope_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/entities/file_data_entity.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/entities/uploaded_document_entity.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/document_upload_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/get_filedata_by_documentid_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/initiate_online_flexi_form_for_v2_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/initiate_online_flexi_form_for_v3_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/intitate_envelope_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/save_as_drafts_usecase.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/participant_color_handler.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/viewmodels/doc_initiation_page_state.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/company_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participants_group_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_details_step2_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_step1_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_step3_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/flexi_esign_response_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_control_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_drafts_data_by_id_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class GlobalEnvelopeViewModel extends StateNotifier<GlobalEnvelopeState>
    with ResettableNotifier<GlobalEnvelopeState> {
  final IntitateEnvelopeUsecase _intitateEnvelopeUsecase;
  final SaveAsDraftsUsecase _saveAsDraftsUsecase;
  final DocumentUploadUsecase _documentUploadUsecase;
  final InitiateOnlineFlexiFormForV2Usecase
      _initiateOnlineFlexiFormForV2Usecase;
  final InitiateOnlineFlexiFormForV3Usecase
      _initiateOnlineFlexiFormForV3Usecase;
  final GetFiledataByDocumentidUsecase _getFiledataByDocumentidUsecase;
  final GetDraftsDataByIdUsecase _getDraftsDataByIdUsecase;
  // final LocationService _locationService;
  final GlobalEnvelopeDatasource _stateDataSource;

  GlobalEnvelopeViewModel(
    this._intitateEnvelopeUsecase,
    this._documentUploadUsecase,
    this._initiateOnlineFlexiFormForV2Usecase,
    this._initiateOnlineFlexiFormForV3Usecase,
    // this._locationService,
    this._saveAsDraftsUsecase,
    this._getFiledataByDocumentidUsecase,
    this._getDraftsDataByIdUsecase,
    this._stateDataSource,
  ) : super(GlobalEnvelopeState());

  @override
  void reset() {
    state = GlobalEnvelopeState();
  }

  void updateEnvelopeName(String name) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(name: name),
    );
  }

  void updateReferenceNumber(String referenceNumber) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(
        referenceNumber: referenceNumber,
      ),
    );
  }

  void updateDocuments(List<EMDocumentEntity> documents) {
    print('updateDocuments in global');
    state = state.copyWith(
      envelope: state.envelope.copyWith(documents: documents),
    );
  }

  void addDocuments(List<EMDocumentEntity> newDocuments) {
    final updatedDocuments = [...?state.envelope.documents, ...newDocuments];
    updateDocuments(updatedDocuments);
  }

  void removeDocument(EMDocumentEntity document) {
    final updatedDocuments = [...?state.envelope.documents]..remove(document);
    final updatedProgressMap = Map<String, double>.from(state.progressMap)
      ..remove(document.documentId);

    state = state.copyWith(
      envelope: state.envelope.copyWith(documents: updatedDocuments),
      progressMap: updatedProgressMap,
    );
  }

  void updateParticipants(List<ParticipantEntity> participants) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(participants: participants),
    );
  }

  void addParticipants(List<ParticipantEntity> newParticipants) {
    final existingParticipants = state.envelope.participants ?? [];
    final updatedParticipants = [
      ...existingParticipants,
      ...newParticipants.asMap().entries.map((entry) {
        final colorSet = ParticipantColorManager.getNextAvailableColorSet();

        return entry.value.copyWith(
          backgroundColor: colorSet.background,
          borderColor: colorSet.border,
        );
      }),
    ];

    updateParticipants(updatedParticipants);
  }

  void updateEmptyDraftParticipants(List<ParticipantEntity> participants) {
    state = state.copyWith(emptyDraftParticipants: participants);
  }

  void removeParticipant(ParticipantEntity participant) {
    ParticipantColorManager.releaseColorSet(
      background: participant.backgroundColor,
      border: participant.borderColor,
    );

    final updatedParticipants = [...?state.envelope.participants]
      ..remove(participant);
    updateParticipants(updatedParticipants);
  }

  void updateGroups(List<ParticipantsGroupEntity> groups) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(groups: groups),
    );
  }

  void addGroup(ParticipantsGroupEntity group) {
    final updatedGroups = [...?state.envelope.groups, group];
    updateGroups(updatedGroups);
  }

  void removeGroup(ParticipantsGroupEntity group) {
    final updatedGroups = [...?state.envelope.groups]..remove(group);
    updateGroups(updatedGroups);
  }

  void updateCompany(CompanyEntity? company) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(company: company),
    );
  }

  void updateWorkflowType(WorkflowType workflowType) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(workflowtype: workflowType),
    );
  }

  void toggleSigningFlowType(ParticipantEntity participant) {
    state = state.copyWith(
        envelope: state.envelope.copyWith(
            participants: (state.envelope.participants ?? []).map((p) {
      return p.email == participant.email
          ? p.copyWith(
              signingFlowType: p.signingFlowType == WorkflowType.parallel
                  ? WorkflowType.series
                  : WorkflowType.parallel)
          : p;
    }).toList()));
  }

  void updateProgressMap(String documentId, double progress) {
    final updatedProgressMap = Map<String, double>.from(state.progressMap);
    updatedProgressMap[documentId] = progress;
    state = state.copyWith(progressMap: updatedProgressMap);
  }

  void reorderDocuments(List<EMDocumentEntity> reorderedDocuments) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(documents: reorderedDocuments),
    );
  }

  // Mark a document as merged and update merged documents list
  void markDocumentAsMerged(EMDocumentEntity document) {
    final updatedMergedDocuments = [...state.mergedDocuments, document];
    state = state.copyWith(
      hasMergedDocuments: true,
      mergedDocuments: updatedMergedDocuments,
    );
  }

  void removeMergedDocument(EMDocumentEntity document) {
    final updatedMergedDocuments = state.mergedDocuments
        .where((mergedDoc) => mergedDoc.documentId != document.documentId)
        .toList();

    state = state.copyWith(
      mergedDocuments: updatedMergedDocuments,
      hasMergedDocuments: updatedMergedDocuments.isNotEmpty,
    );
  }

  // Clear the merged documents list and reset the merge indicator
  void clearMergedDocuments() {
    state = state.copyWith(
      hasMergedDocuments: false,
      mergedDocuments: [],
    );
  }

  void addEStampingToEnvelope(EStampingEntity? eStampingEntity) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(eStampingEntity: eStampingEntity),
    );
  }

  void removeEStampingFromEnvelope() {
    state = state.copyWith(
      envelope: state.envelope.copyWith(eStampingEntity: null),
    );
  }

  void updateEnvelopeExpiry(String expiry) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(envelopeExpiry: expiry),
    );
  }

  void updateWatermark(String watermark) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(watermark: watermark),
    );
  }

  void updateReminders(String reminder) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(reminder: reminder),
    );
  }

  void updateLanguage(String language) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(language: language),
    );
  }

  void updateContract(ContractType contract) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(contract: contract),
    );
    if (contract.contractNumber == "4") {
      state = state.copyWith(
        estampingDetailsTotalSteps: 2,
        estampingDetailsPages: const [
          PageData(
              title: 'Envelope details',
              widget: EstampingEnvelopeDetailsStep1Widget()),
          PageData(
            title: 'Participant details',
            widget: EstampingDetailsStep2Widget(),
          ),
        ],
      );
    } else if (contract.contractNumber == "1") {
      state = state.copyWith(
        estampingDetailsTotalSteps: 3,
        estampingDetailsPages: [
          const PageData(
              title: 'Envelope details',
              widget: EstampingEnvelopeDetailsStep1Widget()),
          const PageData(
            title: 'Participant details',
            widget: EstampingDetailsStep2Widget(),
          ),
          const PageData(
              title: 'Loan Details',
              widget: EstampingEnvelopeDetailsStep3Widget()),
        ],
      );
    }
  }

  void updateFirstPartyName(String firstPartyName) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(firstPartyName: firstPartyName),
    );
  }

  void updateSecondPartyName(String secondPartyName) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(secondPartyName: secondPartyName),
    );
  }

  void updateStateName(String stateName) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(stateName: stateName),
    );
  }

  void updateDescription(String description) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(description: description),
    );
  }

  void updateArticleCode(String articleCode, EMDocumentEntity document) {
    final updatedDocument = document.copyWith(articleCode: articleCode);

    final updatedDocuments = state.envelope.documents!
        .map(
          (doc) =>
              doc.documentId == document.documentId ? updatedDocument : doc,
        )
        .toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(documents: updatedDocuments),
    );
  }

  void updateStampDutyAmount(
      String stampDutyAmount, EMDocumentEntity document) {
    final updatedDocument = document.copyWith(stampDutyAmount: stampDutyAmount);

    final updatedDocuments = state.envelope.documents!
        .map(
          (doc) =>
              doc.documentId == document.documentId ? updatedDocument : doc,
        )
        .toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(documents: updatedDocuments),
    );
  }

  void updateCosiderationAmount(
      String considerationPrice, EMDocumentEntity document) {
    final updatedDocument =
        document.copyWith(considerationPrice: considerationPrice);

    final updatedDocuments = state.envelope.documents!
        .map(
          (doc) =>
              doc.documentId == document.documentId ? updatedDocument : doc,
        )
        .toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(documents: updatedDocuments),
    );
  }

  void updateConstitutionParty(
      String constitutionParty, ParticipantEntity participant) {
    final updateParticipant =
        participant.copyWith(partyConstitution: constitutionParty);

    final updatedParticipants = state.envelope.participants!.map((p) {
      if (p.email == participant.email) {
        return updateParticipant;
      }
      return p;
    }).toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(participants: updatedParticipants),
    );

    print('updateConstitutionParty in global: ${state.envelope.participants}');
  }

  void updateRelationOfParty(
      String relationOfParty, ParticipantEntity participant) {
    final updateParticipant =
        participant.copyWith(relationOfParty: relationOfParty);

    final updatedParticipants = state.envelope.participants!.map((p) {
      if (p.email == participant.email) {
        return updateParticipant;
      }
      return p;
    }).toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(participants: updatedParticipants),
    );

    print('updateConstitutionParty in global: ${state.envelope.participants}');
  }

  void updateMobile(String mobile, ParticipantEntity participant) {
    final updatedParticipants = state.envelope.participants!.map((p) {
      if (p.email == participant.email) {
        return p.copyWith(mobile: mobile);
      }
      return p;
    }).toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(participants: updatedParticipants),
    );
  }

  void updateDocType(String docType, ParticipantEntity participant) {
    final updatedParticipants = state.envelope.participants!.map((p) {
      if (p.email == participant.email) {
        return p.copyWith(docType: docType);
      }
      return p;
    }).toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(participants: updatedParticipants),
    );
  }

  void updatePanNumber(String panNumber, ParticipantEntity participant) {
    final updatedParticipants = state.envelope.participants!.map((p) {
      if (p.email == participant.email) {
        return p.copyWith(panNumber: panNumber);
      }
      return p;
    }).toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(participants: updatedParticipants),
    );
  }

  void updateDateOfBirth(String dateOfBirth, ParticipantEntity participant) {
    final updatedParticipants = state.envelope.participants!.map((p) {
      if (p.email == participant.email) {
        return p.copyWith(dateOfBirth: dateOfBirth);
      }
      return p;
    }).toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(participants: updatedParticipants),
    );
  }

  void updateEmilId(String emilId, ParticipantEntity participant) {
    final updatedParticipants = state.envelope.participants!.map((p) {
      if (p.email == participant.email) {
        return p.copyWith(email: emilId);
      }
      return p;
    }).toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(participants: updatedParticipants),
    );
  }

  void updatePerticipantName(
      String participantName, ParticipantEntity participant) {
    final updatedParticipants = state.envelope.participants!.map((p) {
      if (p.email == participant.email) {
        return p.copyWith(name: participantName);
      }
      return p;
    }).toList();

    state = state.copyWith(
      envelope: state.envelope.copyWith(participants: updatedParticipants),
    );
  }

  void updateAdditionalMessage(String additionalMessage) {
    state = state.copyWith(
      envelope: state.envelope.copyWith(additionalMessage: additionalMessage),
    );
  }

  void addAttachments(List<EMDocumentEntity> newAttachments) {
    final updatedAttachments = [
      ...state.envelope.attachments,
      ...newAttachments
    ];
    updateAttachments(updatedAttachments);
  }

  void updateAttachments(List<EMDocumentEntity> attachments) {
    print('updateattachments in global');
    state = state.copyWith(
      envelope: state.envelope.copyWith(attachments: attachments),
    );
  }

  void removeAttachment(EMDocumentEntity document) {
    final updatedDocuments = [...state.envelope.attachments]..remove(document);
    final updatedProgressMap = Map<String, double>.from(state.progressMap)
      ..remove(document.documentId);

    state = state.copyWith(
      envelope: state.envelope.copyWith(attachments: updatedDocuments),
      progressMap: updatedProgressMap,
    );
  }

  Future<List<InitiateEnvelopeDto>> _convertToDtos({
    List<DraggableElementEntity>? draggableElements,
    String? signatureImage,
    required WidgetRef ref,
    bool isDraft = false,
  }) async {
    print('Inside _convertToDtos.....');

    List<InitiateEnvelopeDto> initiateEnvelopeDtos = [];

    for (int i = 0; i < state.envelope.uploadedDocuments.length; i++) {
      final dto = InitiateEnvelopeDto.fromEnvelope(
        state.envelope,
        i,
        draggableElements: draggableElements,
        location: ref.read(signatureProvider).location,
        geoTaggingLocation: '',
        signatureImage: signatureImage,
        ref: ref,
        isDraft: isDraft,
      );
      initiateEnvelopeDtos.add(dto);
    }

    print('Dtos - $initiateEnvelopeDtos');
    return initiateEnvelopeDtos;
  }

  Future<InitiateEnvelopeResponseEntity> initiateEnvelope(
      WidgetRef ref,
      List<DraggableElementEntity> draggableElements,
      BuildContext context) async {
    print('Inside Initiating Envelope.....');
    final userSignatureState = ref.watch(userSignatureProvider);

    late InitiateEnvelopeResponseEntity response;

    List<InitiateEnvelopeDto> initiateEnvelopeDtos = await _convertToDtos(
      draggableElements: draggableElements,
      signatureImage: userSignatureState.base64Signatures.isNotEmpty
          ? userSignatureState.base64Signatures.last
          : null,
      ref: ref,
    );

    if (userSignatureState.version == SignatureType.eSignature) {
      response = await _intitateEnvelopeUsecase.call(initiateEnvelopeDtos);
    } else if (userSignatureState.version == SignatureType.v2) {
      response =
          await _initiateOnlineFlexiFormForV2Usecase.call(initiateEnvelopeDtos);
    } else if (userSignatureState.version == SignatureType.v3) {
      response =
          await _initiateOnlineFlexiFormForV3Usecase.call(initiateEnvelopeDtos);
    }

    state = state.copyWith(onlineFlexiFormResponse: response);

    Future.delayed(const Duration(milliseconds: 50), () {});

    return response;
  }

  Future<bool> uploadDocuments() async {
    List<DocumentUploadDto> documentUploadDtos = [];

    for (int i = 0; i < state.envelope.documents!.length; i++) {
      final document = state.envelope.documents![i];
      documentUploadDtos.add(
        DocumentUploadDto.fromEmDocumentEntity(
            document, i, state.envelope.name ?? ''),
      );
    }

    final response = await _documentUploadUsecase.call(documentUploadDtos);
    state = state.copyWith(
      envelope: state.envelope.copyWith(
        uploadedDocuments: response,
      ),
    );

    print('State - $state');
    return true;
  }

  setFlexiEsign(FlexiEsignResponseEntity esignResponseEntity) {
    state = state.copyWith(esignResponseEntity: esignResponseEntity);
  }

  resetFlexiEsign() {
    state =
        state.copyWith(esignResponseEntity: const FlexiEsignResponseEntity());
  }

  void goToNextEstampingDetailsPage(BuildContext context) {
    if (state.estampingDetailsCurrentStep == state.estampingDetailsTotalSteps) {
      context.pushNamed('OptionalSettingsPage');
    } else {
      state = state.copyWith(
        estampingDetailsCurrentStep: state.estampingDetailsCurrentStep + 1,
      );
    }
  }

  void goToPreviousEstampingDetailsPage() {
    if (state.estampingDetailsCurrentStep == 1) {
      return;
    }
    state = state.copyWith(
      estampingDetailsCurrentStep: state.estampingDetailsCurrentStep - 1,
    );
  }

  Future<InitiateEnvelopeResponseEntity> saveAsDraft({
    required WidgetRef ref,
    List<DraggableElementEntity>? draggableElements,
    required BuildContext context,
  }) async {
    List<InitiateEnvelopeDto> draftDtos = await _convertToDtos(
        draggableElements: draggableElements, ref: ref, isDraft: true);

    final response = await _saveAsDraftsUsecase.call(draftDtos);
    return response;
  }

  Future<List<FileDataModel>> getFileDataByDocumentId(int documentId) async {
    final response = await _getFiledataByDocumentidUsecase.call(documentId);

    final newDocument = response.map((doc) {
      return EMDocumentEntity(
        documentId: documentId.toString(),
        title: doc.documentName ?? '',
        status: 'Uploaded',
        fileData: doc.fileData ?? '',
      );
    }).toList();

    final newUploadedDocument = response.map((doc) {
      return UploadedDocumentEntity(
        documentId: documentId,
        documentName: doc.documentName ?? '',
      );
    }).toList();

    // If this is the first document, set the envelope name
    if (state.envelope.name?.isEmpty ?? true) {
      state = state.copyWith(
        envelope: state.envelope.copyWith(
          name: newDocument.first.title.split('.pdf').first,
          // workflowtype: WorkflowType.series,
        ),
      );
    }

    // Merge with existing documents
    final updatedDocuments = [...?state.envelope.documents, ...newDocument];
    final updatedUploadedDocuments = [
      ...state.envelope.uploadedDocuments,
      ...newUploadedDocument
    ];

    state = state.copyWith(
      envelope: state.envelope.copyWith(
        documents: updatedDocuments,
        uploadedDocuments: updatedUploadedDocuments,
      ),
      isDraft: true,
    );

    print('Added document ID: $documentId');
    print('Total documents: ${updatedDocuments.length}');

    return response;
  }

  Future<List<SigningControlEntity>> getDraftsDetails(int documentId,
      {bool shouldAddParticipants = true}) async {
    final draftsDetails = await _getDraftsDataByIdUsecase.call(documentId);

    if (draftsDetails.isEmpty) return [];

    if (shouldAddParticipants) {
      // Regular participants with full details
      final actualParticipants = <ParticipantEntity>[];

      // Dummy placeholders
      final dummyParticipants = <ParticipantEntity>[];

      for (var signingControl in draftsDetails) {
        if (signingControl.subInfo != null &&
            signingControl.subInfo!.isNotEmpty) {
          // This is a real participant with complete info
          final name = (signingControl.subInfo ?? '').split(',')[0];
          final email = (signingControl.subInfo ?? '').split(',')[1];
          final subscriberId =
              int.parse(signingControl.assignedSubscriberId ?? '0');

          actualParticipants.add(ParticipantEntity(
            subscriberId: subscriberId,
            email: email,
            name: name.isNotEmpty ? name : email,
            role: signingControl.controlId == 0
                ? ParticipantRole.reviewer
                : ParticipantRole.signer,
          ));
        } else {
          // This is a placeholder participant
          final name = 'Signatory ${signingControl.assignedTo}';
          final email = 'signatory${signingControl.assignedTo}@dummy.com';
          final subscriberId = signingControl.assignedTo;

          dummyParticipants.add(ParticipantEntity(
            subscriberId: subscriberId,
            email: email,
            name: name,
            role: signingControl.controlId == 0
                ? ParticipantRole.reviewer
                : ParticipantRole.signer,
          ));
        }
      }

      // Deduplicate participants to get unique ones
      final uniqueActualParticipants = actualParticipants
          .fold<Map<int, ParticipantEntity>>({}, (map, participant) {
            if (participant.subscriberId != null) {
              map[participant.subscriberId!] = participant;
            }
            return map;
          })
          .values
          .toList();

      final uniqueDummyParticipants = dummyParticipants
          .fold<Map<int, ParticipantEntity>>({}, (map, participant) {
            if (participant.subscriberId != null) {
              map[participant.subscriberId!] = participant;
            }
            return map;
          })
          .values
          .toList();

      // Add actual participants to the envelope
      if (uniqueActualParticipants.isNotEmpty) {
        addParticipants(uniqueActualParticipants);
      }

      // Store dummy participants separately in state
      if (uniqueDummyParticipants.isNotEmpty) {
        state = state.copyWith(emptyDraftParticipants: uniqueDummyParticipants);

        // Also add them to the regular participants list
        // for completeness (they'll be identified by name later)
        addParticipants(uniqueDummyParticipants);
      }
    }

    return draftsDetails;
  }

  Future<void> discardEnvelope() async {
    try {
      ParticipantColorManager.resetColors();

      state = state.copyWith(
        envelope: state.envelope.copyWith(
          documents: [], // Clear documents
          uploadedDocuments: [], // Clear uploaded documents
          participants: [],
          participantOrGroups: [],
          groups: [],
          name: '',
          referenceNumber: '',
        ),
        progressMap: {}, // Clear progress map
        mergedDocuments: [], // Clear merged documents
        hasMergedDocuments: false, // Reset merged documents flag
      );

      print('Documents discarded successfully');
    } catch (e) {
      print('Error discarding documents: $e');
      // Handle error appropriately
    }
  }

  Future<void> getStateNames() async {
    try {
      final states = await _stateDataSource.getStampStates();
      state = state.copyWith(estampingStates: states);
    } catch (e) {
      rethrow;
    }
  }

  Future<void> getArticleByState(String stateCode) async {
    try {
      final articles = await _stateDataSource.getArticleCodesByState(stateCode);
      state = state.copyWith(estampingArticles: articles);
    } catch (e) {
      rethrow;
    }
  }
  //loan details updation

  void updateLoanNo(String? loanNo) {
    state = state.copyWith(
      loanDetails: state.loanDetails.copyWith(loanNo: loanNo),
    );
  }

  void updateSanctionNo(String? sanctionNo) {
    state = state.copyWith(
      loanDetails: state.loanDetails.copyWith(sanctionNo: sanctionNo),
    );
  }

  void updateRegistrationType(String? registrationType) {
    state = state.copyWith(
      loanDetails:
          state.loanDetails.copyWith(registrationType: registrationType),
    );
  }

  void updateInstallmentAmount(String? installmentAmount) {
    state = state.copyWith(
      loanDetails:
          state.loanDetails.copyWith(installmentAmount: installmentAmount),
    );
  }

  void updateSanctionAmount(String? sanctionAmount) {
    state = state.copyWith(
      loanDetails: state.loanDetails.copyWith(sanctionAmount: sanctionAmount),
    );
  }

  void updateSanctionDate(DateTime? sanctionDate) {
    state = state.copyWith(
      loanDetails: state.loanDetails.copyWith(sanctionDate: sanctionDate),
    );
  }

  void updateRateOfInterest(String? rateOfInterest) {
    state = state.copyWith(
      loanDetails: state.loanDetails.copyWith(rateOfInterest: rateOfInterest),
    );
  }

  void updateAccountStatus(String? accountStatus) {
    state = state.copyWith(
      loanDetails: state.loanDetails.copyWith(accountStatus: accountStatus),
    );
  }

  void updateFundingStatus(String? fundingStatus) {
    state = state.copyWith(
      loanDetails: state.loanDetails.copyWith(fundingStatus: fundingStatus),
    );
  }

  void updateLoanTenure(String? loanTenure) {
    state = state.copyWith(
      loanDetails: state.loanDetails.copyWith(loanTenure: loanTenure),
    );
  }

  void updateFacilityNameOfTheLoan(String? facilityNameOfTheLoan) {
    state = state.copyWith(
      loanDetails: state.loanDetails
          .copyWith(facilityNameOfTheLoan: facilityNameOfTheLoan),
    );
  }

  void updateCreditSubType(String? creditSubType) {
    state = state.copyWith(
      loanDetails: state.loanDetails.copyWith(creditSubType: creditSubType),
    );
  }

  void updateReview(String comment) {
    state = state.copyWith(reviewerComment: comment);
  }

  void clearReview() {
    state = state.copyWith(reviewerComment: '');
  }
}
