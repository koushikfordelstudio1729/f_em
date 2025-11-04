import 'package:em_signer_flutter/pages/all_envelopes/data/model/document_model.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_details_entity.dart';

class EnvelopeDetailsResponse {
  final int workflowId;
  final String documentNumber;
  final String originatorId;
  final String nextSignatoryName;
  final String nextSignatoryId;
  final String? referenceNo;
  final String category;
  final int commentCount;
  final int attachmentCount;
  final List<DocumentModel> documentList;

  EnvelopeDetailsResponse({required this.workflowId, required this.documentNumber, required this.originatorId, required this.nextSignatoryName, required this.nextSignatoryId,
  required this.referenceNo, required this.category, required this.commentCount, required this.attachmentCount, required this.documentList});

  factory EnvelopeDetailsResponse.fromJson(Map<String, dynamic> json) {
    return EnvelopeDetailsResponse(
      workflowId: json['WorkflowId'] as int,
      documentNumber: json['DocumentNumber'] as String,
      originatorId: json['OriginatorId'] as String,
      nextSignatoryName: json['NextSignatoryName'] as String,
      nextSignatoryId: json['NextSignatoryId'] as String,
      referenceNo: json['ReferenceNo'] as String?,
      category: json['Category'] as String,
      commentCount: json['CommentCount'] as int,
      attachmentCount: json['AttachmentCount'] as int,
      documentList: (json['DocumentList'] as List)
          .map((doc) => DocumentModel.fromJson(doc as Map<String, dynamic>))
          .toList(),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'WorkflowId': workflowId,
      'DocumentNumber': documentNumber,
      'OriginatorId': originatorId,
      'NextSignatoryName': nextSignatoryName,
      'NextSignatoryId': nextSignatoryId,
      'ReferenceNo': referenceNo,
      'Category': category,
      'CommentCount': commentCount,
      'AttachmentCount': attachmentCount,
      'DocumentList': documentList.map((doc) => doc.toJson()).toList(),
    };
  }
  EnvelopeDetailsEntity toEntity() {
    return EnvelopeDetailsEntity(
      workflowId: workflowId,
      documentNumber: documentNumber,
      originatorId: originatorId,
      nextSignatoryName: nextSignatoryName,
      nextSignatoryId: nextSignatoryId,
      referenceNo: referenceNo,
      category: category,
      commentCount: commentCount,
      attachmentCount: attachmentCount,
      documents: documentList.map((document) => DocumentEntity(documentName: document.documentName,
      documentId: document.documentId)
    ).toList());
  }

  factory EnvelopeDetailsResponse.fromEntity(EnvelopeDetailsEntity entity) {
    return EnvelopeDetailsResponse(
      workflowId: entity.workflowId,
      documentNumber: entity.documentNumber,
      originatorId: entity.originatorId,
      nextSignatoryName: entity.nextSignatoryName,
      nextSignatoryId: entity.nextSignatoryId,
      referenceNo: entity.referenceNo,
      category: entity.category,
      commentCount: entity.commentCount,
      attachmentCount: entity.attachmentCount,
      documentList: entity.documents
          .map((doc) => DocumentModel.fromEntity(doc as DocumentEntity))
          .toList(),
    );
  }
}