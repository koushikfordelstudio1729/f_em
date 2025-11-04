import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/envelope_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/loand_details_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/viewmodels/doc_initiation_page_state.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_details_step2_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_step1_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_articlecodes_entities.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_states_entities.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/flexi_esign_response_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/initiate_envelope_response_entity.dart';

class GlobalEnvelopeState {
  final EnvelopeEntity envelope;
  final Map<String, double> progressMap;
  final bool hasMergedDocuments;
  final List<EMDocumentEntity> mergedDocuments;
  final List<PageData> estampingDetailsPages;
  final int estampingDetailsCurrentStep;
  final int estampingDetailsTotalSteps;
  final FlexiEsignResponseEntity? esignResponseEntity;
  final String location;
  final bool isDraft;
  final List<ParticipantEntity> emptyDraftParticipants;
  final List<EstampingStateEntity> estampingStates;
  final List<ArticleEntity> estampingArticles;
  final LoanDetailsEntity loanDetails;
  final String? reviewerComment;

  final InitiateEnvelopeResponseEntity? onlineFlexiFormResponse;

  GlobalEnvelopeState({
    EnvelopeEntity? envelope,
    Map<String, double>? progressMap,
    this.hasMergedDocuments = false,
    this.mergedDocuments = const [],
    this.estampingDetailsPages = const [
      PageData(
          title: 'Envelope details',
          widget: EstampingEnvelopeDetailsStep1Widget()),
      PageData(
        title: 'Participant details',
        widget: EstampingDetailsStep2Widget(),
      ),
    ],
    this.estampingDetailsCurrentStep = 1,
    this.estampingDetailsTotalSteps = 2,
    this.esignResponseEntity,
    this.location = '',
    this.isDraft = false,
    this.emptyDraftParticipants = const [],
    this.estampingStates = const [],
    this.estampingArticles = const [],
    this.onlineFlexiFormResponse,
    this.reviewerComment,
    LoanDetailsEntity? loanDetails,
  })  : envelope = envelope ?? EnvelopeEntity(),
        progressMap = progressMap ?? {},
        loanDetails = loanDetails ?? LoanDetailsEntity();

  GlobalEnvelopeState copyWith({
    EnvelopeEntity? envelope,
    Map<String, double>? progressMap,
    bool? hasMergedDocuments,
    List<EMDocumentEntity>? mergedDocuments,
    List<PageData>? estampingDetailsPages,
    int? estampingDetailsCurrentStep,
    int? estampingDetailsTotalSteps,
    FlexiEsignResponseEntity? esignResponseEntity,
    String? location,
    bool? isDraft,
    List<ParticipantEntity>? emptyDraftParticipants,
    List<EstampingStateEntity>? estampingStates,
    List<ArticleEntity>? estampingArticles,
    InitiateEnvelopeResponseEntity? onlineFlexiFormResponse,
    LoanDetailsEntity? loanDetails,
    String? reviewerComment,
  }) {
    return GlobalEnvelopeState(
      envelope: envelope ?? this.envelope,
      progressMap: progressMap ?? this.progressMap,
      hasMergedDocuments: hasMergedDocuments ?? this.hasMergedDocuments,
      mergedDocuments: mergedDocuments ?? this.mergedDocuments,
      estampingDetailsPages:
          estampingDetailsPages ?? this.estampingDetailsPages,
      estampingDetailsCurrentStep:
          estampingDetailsCurrentStep ?? this.estampingDetailsCurrentStep,
      estampingDetailsTotalSteps:
          estampingDetailsTotalSteps ?? this.estampingDetailsTotalSteps,
      esignResponseEntity: esignResponseEntity ?? this.esignResponseEntity,
      location: location ?? this.location,
      isDraft: isDraft ?? this.isDraft,
      emptyDraftParticipants:
          emptyDraftParticipants ?? this.emptyDraftParticipants,
      estampingStates: estampingStates ?? this.estampingStates,
      estampingArticles: estampingArticles ?? this.estampingArticles,
      onlineFlexiFormResponse:
          onlineFlexiFormResponse ?? this.onlineFlexiFormResponse,
      loanDetails: loanDetails ?? this.loanDetails,
      reviewerComment: reviewerComment ?? this.reviewerComment,
    );
  }
}
