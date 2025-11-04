import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/flexi_esign_response_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/users_for_delegate_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/attachment_file_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/delegate_to_someone_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/document_log_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/pdf_file_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_envelope_entity.dart';

import '../../../all_envelopes/domain/entities/bulk_eign_my_signature_entity.dart';

class DocumentSigningPageState {
  final bool isLoading;
  final bool isInitializing;
  final SigningEnvelopeEntity envelope;
  final int templateId;
  final bool isDelegated;
  final List<DocumentLogEntity> docLogs;
  final List<AttachmentFileEntity> attachments;
  final Map<String, double> progressMap;
  final List<Map<String, String>> base64Files; // Added base64Files list
  final List<DraggableElementEntity> controls;
  final int currentControlField;
  final List<PdfFileEntity> pdfFiles;
  final String? declinedRemark;
  final bool isDownloading;
  final bool isReviewer;
  final String reviewerComment;
  final List<UsersForDelegateModel> usersForDelegate;
  final List<UsersForDelegateModel> filteredUsersForDelegate;
  final DelegateToSomeoneEntity delegateToSomeoneEntity;
  final FlexiEsignResponseEntity? esignResponseEntity;
  final SigningStatus signingStatus;
  final BulkeSignMySignatureResponseEntity? entity;

  DocumentSigningPageState({
    required this.envelope,
    this.templateId = 1,
    this.docLogs = const [],
    this.isLoading = false,
    this.isInitializing = false,
    this.attachments = const [],
    this.progressMap = const {},
    this.base64Files = const [], // Initialize base64Files as empty list
    this.controls = const [],
    this.currentControlField = 0,
    this.pdfFiles = const [],
    this.declinedRemark,
    this.isDownloading = false,
    this.isDelegated = false,
    this.isReviewer = false,
    this.reviewerComment = '',
    this.usersForDelegate = const [],
    this.filteredUsersForDelegate = const [],
    this.delegateToSomeoneEntity = const DelegateToSomeoneEntity(),
    this.esignResponseEntity,
    this.signingStatus = SigningStatus.pending,
    this.entity,
  });

  DocumentSigningPageState copyWith({
    SigningEnvelopeEntity? envelope,
    int? templateId,
    List<DocumentLogEntity>? docLogs,
    bool? isLoading,
    bool? isInitializing,
    List<AttachmentFileEntity>? attachments,
    Map<String, double>? progressMap,
    List<Map<String, String>>? base64Files, // Add base64Files to copyWith
    List<DraggableElementEntity>? controls,
    int? currentControlField,
    List<PdfFileEntity>? pdfFiles,
    String? declinedRemark,
    bool? isDownloading,
    bool? isReviewer,
    bool? isDelegated,
    String? reviewerComment,
    List<UsersForDelegateModel>? usersForDelegate,
    List<UsersForDelegateModel>? filteredUsersForDelegate,
    DelegateToSomeoneEntity? delegateToSomeoneEntity,
    FlexiEsignResponseEntity? esignResponseEntity,
    SigningStatus? signingStatus,
    BulkeSignMySignatureResponseEntity? entity,
  }) {
    return DocumentSigningPageState(
      envelope: envelope ?? this.envelope,
      templateId: templateId ?? this.templateId,
      docLogs: docLogs ?? this.docLogs,
      isLoading: isLoading ?? this.isLoading,
      isInitializing: isInitializing ?? this.isInitializing,
      attachments: attachments ?? this.attachments,
      progressMap: progressMap ?? this.progressMap,
      base64Files:
          base64Files ?? this.base64Files, // Include base64Files in new state
      controls: controls ?? this.controls,
      currentControlField: currentControlField ?? this.currentControlField,
      pdfFiles: pdfFiles ?? this.pdfFiles,
      declinedRemark: declinedRemark ?? this.declinedRemark,
      isDownloading: isDownloading ?? this.isDownloading,
      isReviewer: isReviewer ?? this.isReviewer,
      reviewerComment: reviewerComment ?? this.reviewerComment,
      usersForDelegate: usersForDelegate ?? this.usersForDelegate,
      filteredUsersForDelegate:
          filteredUsersForDelegate ?? this.filteredUsersForDelegate,
          isDelegated: isDelegated ?? this.isDelegated,
      delegateToSomeoneEntity:
          delegateToSomeoneEntity ?? this.delegateToSomeoneEntity,
      esignResponseEntity: esignResponseEntity ?? this.esignResponseEntity,
      signingStatus: signingStatus ?? this.signingStatus,
      entity: entity ?? this.entity,
    );
  }

  @override
  String toString() {
    return 'DocumentSigningPageState(envelope: $envelope, attachments: ${attachments.length}, base64Files: ${base64Files.length}, controls: ${controls.length}, docLogs: ${docLogs.length}, isLoading: $isLoading, progressMap: $progressMap, currentControlField: $currentControlField, isReviewer: $isReviewer, reviewerComment: $reviewerComment, usersForDelegate: $usersForDelegate, esignResponseEntity: $esignResponseEntity, signingStatus: $signingStatus, isDelegated: $isDelegated)';
  }
}
