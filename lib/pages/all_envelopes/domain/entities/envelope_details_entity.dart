

import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_entity.dart';

class EnvelopeDetailsEntity {

  final int workflowId;
  final String documentNumber;
  final String originatorId;
  final String nextSignatoryName;
  final String nextSignatoryId;
  final String? referenceNo;
  final String category;
  final int commentCount;
  final int attachmentCount;
  final List<DocumentEntity> documents;

  EnvelopeDetailsEntity({
    required this.workflowId,
    required this.documentNumber,
    required this.originatorId,
    required this.nextSignatoryName,
    required this.nextSignatoryId,
    this.referenceNo,
    required this.category,
    required this.commentCount,
    required this.attachmentCount,
    required this.documents,
  });
}