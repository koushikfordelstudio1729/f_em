import 'package:em_signer_flutter/pages/document_signing_page/data/models/pdf_document_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/signing_envelope_model.dart';

class SigningEnvelopeEntity {
  final String? base64EnvelopeDocument;
  final String? originatoryName;
  final String? originatorEmail;
  final String? envelopeName;
  final int? numberOfDocuments;
  final List<PDFDocumentModel> documents;
  final List<SignatoryModel> signatories;
  final int workflowId;
  final bool isShareAttachmentsChecked; // Added for UI integration
  final List<int> pfDocumentIds;
  final int? mergedPages;

  SigningEnvelopeEntity({
    this.base64EnvelopeDocument,
    this.originatoryName,
    this.originatorEmail,
    this.envelopeName,
    this.numberOfDocuments = 0,
    this.documents = const [],
    this.signatories = const [],
    this.workflowId = 0,
    this.isShareAttachmentsChecked = false,
    this.pfDocumentIds = const [],
    this.mergedPages,
  });

  SigningEnvelopeEntity copyWith({
    String? base64EnvelopeDocument,
    String? originatoryName,
    String? originatorEmail,
    String? envelopeName,
    int? numberOfDocuments,
    List<PDFDocumentModel>? documents,
    List<SignatoryModel>? signatories,
    int? workflowId,
    bool? isShareAttachmentsChecked,
    List<int>? pfDocumentIds,
    int? mergedPages,
  }) {
    return SigningEnvelopeEntity(
      base64EnvelopeDocument:
          base64EnvelopeDocument ?? this.base64EnvelopeDocument,
      originatoryName: originatoryName ?? this.originatoryName,
      originatorEmail: originatorEmail ?? this.originatorEmail,
      envelopeName: envelopeName ?? this.envelopeName,
      numberOfDocuments: numberOfDocuments ?? this.numberOfDocuments,
      documents: documents ?? this.documents,
      signatories: signatories ?? this.signatories,
      workflowId: workflowId ?? this.workflowId,
      isShareAttachmentsChecked:
          isShareAttachmentsChecked ?? this.isShareAttachmentsChecked,
      pfDocumentIds: pfDocumentIds ?? this.pfDocumentIds,
      mergedPages: mergedPages ?? this.mergedPages,
    );
  }

  @override
  String toString() {
    return 'SigningEnvelopeEntity(base64EnvelopeDocument: $base64EnvelopeDocument, originatoryName: $originatoryName, originatorEmail: $originatorEmail, envelopeName: $envelopeName, numberOfDocuments: $numberOfDocuments, isShareAttachmentsChecked: $isShareAttachmentsChecked, pfDocumentIds: $pfDocumentIds, mergedPages: $mergedPages)';
  }
}
