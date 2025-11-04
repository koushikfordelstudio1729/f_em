import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_entity.dart';

class DocumentModel {
  final String documentName;
  final int documentId;
   DocumentModel({
    required this.documentName,
    required this.documentId,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      documentName: json['DocumentName'] as String,
      documentId: json['DocuemntId'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'DocumentName': documentName,
      'DocuemntId': documentId,
    };
  }

  DocumentEntity toEntity() {
    return DocumentEntity(
      documentName: documentName,
      documentId: documentId,
    );
  }
  factory DocumentModel.fromEntity(DocumentEntity entity) {
    return DocumentModel(
      documentName: entity.documentName!,
      documentId: entity.documentId!,
    );
  }
}