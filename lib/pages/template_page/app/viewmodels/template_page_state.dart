// Update TemplatePageState to include folders
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';
import 'package:em_signer_flutter/pages/template_page/app/viewmodels/form_template_flow_state.dart';
import 'package:em_signer_flutter/pages/template_page/app/viewmodels/template_initiation_form_state.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_control_details_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_template_details_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_entity.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/template_folder_entity.dart';

class TemplatePageState {
  final bool hasTemplateFolders;
  final bool hasTemplates;
  final List<TemplateEntity> templates;
  final List<TemplateFolderEntity> folders;
  final TemplateInitiationFormState templateInitiationFormState;
  final bool isLoading;
  final bool isInitializing;
  final String? error;
  final List<FlexiFormTemplateDetailsEntity> templateDetails;
  final List<DraggableElementEntity> controls;
  final Map<int, FlexiFormControlDetailsEntity>? flexiFormControlDetails;
  final int currentTemplateDocIndex;
  final int currentPageIndex;
  final List<ParticipantEntity> allParticipants;
  final List<ParticipantEntity> selectedParticipants;
  final List<ParticipantEntity> filteredParticipants;
  final List<ParticipantEntity>? originalParticipantsWhileUpdate;
  final List<DraggableElementEntity>? originalControlsWhileUpdate;
  final int signatoryCount;
  final int requiredParticipants;
  final List<String> emailIdSelectedPreference;
  final bool isSignatureAdded;

  final String? envelopeExpiry;
  final String? watermark;
  final String? reminder;
  final String? language;
  final String? additionalMessage;
  final List<EMDocumentEntity> attachments;
  final Map<String, double> progressMap;
  final FormTemplateFlowState formTemplateFlowState;
  final bool searchOpened;
  final String searchQuery;
  final List<TemplateEntity> filteredTemplates;
  final List<TemplateFolderEntity> filteredTemplateFolders;
  final bool referenceNumberExists;
  final SigningStatus signingStatus;
  final InitiateEnvelopeResponseEntity? onlineFlexiFormResponse;
  final ParticipantEntity currentUser;

  TemplatePageState({
    this.hasTemplateFolders = false,
    this.hasTemplates = false,
    this.templates = const [],
    this.folders = const [],
    this.isLoading = false,
    this.isInitializing = false,
    this.templateInitiationFormState = const TemplateInitiationFormState(),
    this.error,
    this.templateDetails = const [],
    this.controls = const [],
    this.flexiFormControlDetails,
    this.currentTemplateDocIndex = 0,
    this.currentPageIndex = 0,
    this.allParticipants = const [],
    this.selectedParticipants = const [],
    this.filteredParticipants = const [],
    this.originalParticipantsWhileUpdate,
    this.originalControlsWhileUpdate,
    this.signatoryCount = 0,
    this.requiredParticipants = 0,
    this.emailIdSelectedPreference = const [],
    this.isSignatureAdded = false,
    this.envelopeExpiry,
    this.watermark,
    this.reminder,
    this.language,
    this.additionalMessage,
    this.attachments = const [],
    Map<String, double>? progressMap,
    this.formTemplateFlowState = const FormTemplateFlowState(),
    this.searchOpened = false,
    this.searchQuery = '',
    this.filteredTemplates = const [],
    this.filteredTemplateFolders = const [],
    this.referenceNumberExists = false,
    this.signingStatus = SigningStatus.notNeeded,
    this.onlineFlexiFormResponse,
    this.currentUser = const ParticipantEntity(),
  }) : progressMap = progressMap ?? {};

  TemplatePageState copyWith({
    bool? isLoading,
    bool? isInitializing,
    bool? hasTemplateFolders,
    bool? hasTemplates,
    List<TemplateEntity>? templates,
    List<TemplateFolderEntity>? folders,
    TemplateInitiationFormState? templateInitiationFormState,
    String? error,
    List<DraggableElementEntity>? controls,
    List<FlexiFormTemplateDetailsEntity>? templateDetails,
    Map<int, FlexiFormControlDetailsEntity>? flexiFormControlDetails,
    int? currentTemplateDocIndex,
    int? currentPageIndex,
    List<ParticipantEntity>? allParticipants,
    List<ParticipantEntity>? selectedParticipants,
    List<ParticipantEntity>? filteredParticipants,
    List<ParticipantEntity>? originalParticipantsWhileUpdate,
    List<DraggableElementEntity>? originalControlsWhileUpdate,
    bool? isSignatureAdded,
    int? requiredParticipants,
    int? signatoryCount,
    List<String>? emailIdSelectedPreference,
    String? envelopeExpiry,
    String? watermark,
    String? reminder,
    String? language,
    String? additionalMessage,
    List<EMDocumentEntity>? attachments,
    Map<String, double>? progressMap,
    FormTemplateFlowState? formTemplateFlowState,
    bool? searchOpened,
    String? searchQuery,
    List<TemplateEntity>? filteredTemplates,
    List<TemplateFolderEntity>? filteredTemplateFolders,
    bool? referenceNumberExists,
    SigningStatus? signingStatus,
    InitiateEnvelopeResponseEntity? onlineFlexiFormResponse,
    ParticipantEntity? currentUser,
  }) {
    return TemplatePageState(
      isLoading: isLoading ?? this.isLoading,
      isInitializing: isInitializing ?? this.isInitializing,
      hasTemplateFolders: hasTemplateFolders ?? this.hasTemplateFolders,
      hasTemplates: hasTemplates ?? this.hasTemplates,
      templates: templates ?? this.templates,
      folders: folders ?? this.folders,
      templateInitiationFormState:
          templateInitiationFormState ?? this.templateInitiationFormState,
      error: error ?? this.error,
      controls: controls ?? this.controls,
      templateDetails: templateDetails ?? this.templateDetails,
      flexiFormControlDetails:
          flexiFormControlDetails ?? this.flexiFormControlDetails,
      currentTemplateDocIndex:
          currentTemplateDocIndex ?? this.currentTemplateDocIndex,
      currentPageIndex: currentPageIndex ?? this.currentPageIndex,
      allParticipants: allParticipants ?? this.allParticipants,
      selectedParticipants: selectedParticipants ?? this.selectedParticipants,
      filteredParticipants: filteredParticipants ?? this.filteredParticipants,
      originalParticipantsWhileUpdate: originalParticipantsWhileUpdate ??
          this.originalParticipantsWhileUpdate,
      originalControlsWhileUpdate:
          originalControlsWhileUpdate ?? this.originalControlsWhileUpdate,
      requiredParticipants: requiredParticipants ?? this.requiredParticipants,
      signatoryCount: signatoryCount ?? this.signatoryCount,
      emailIdSelectedPreference:
          emailIdSelectedPreference ?? this.emailIdSelectedPreference,
      isSignatureAdded: isSignatureAdded ?? this.isSignatureAdded,
      envelopeExpiry: envelopeExpiry ?? this.envelopeExpiry,
      watermark: watermark ?? this.watermark,
      reminder: reminder ?? this.reminder,
      language: language ?? this.language,
      additionalMessage: additionalMessage ?? this.additionalMessage,
      attachments: attachments ?? this.attachments,
      progressMap: progressMap ?? this.progressMap,
      formTemplateFlowState:
          formTemplateFlowState ?? this.formTemplateFlowState,
      searchOpened: searchOpened ?? this.searchOpened,
      searchQuery: searchQuery ?? this.searchQuery,
      filteredTemplates: filteredTemplates ?? this.filteredTemplates,
      filteredTemplateFolders:
          filteredTemplateFolders ?? this.filteredTemplateFolders,
      referenceNumberExists:
          referenceNumberExists ?? this.referenceNumberExists,
      signingStatus: signingStatus ?? this.signingStatus,
      onlineFlexiFormResponse:
          onlineFlexiFormResponse ?? this.onlineFlexiFormResponse,
      currentUser: currentUser ?? this.currentUser,
    );
  }
}
