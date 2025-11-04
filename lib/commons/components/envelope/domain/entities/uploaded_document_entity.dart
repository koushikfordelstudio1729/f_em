import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_dto.dart';

class UploadedDocumentEntity {
  final String? documentName;
  final String? documentNumber;
  final int? documentId;
  final List<MergeDocumentDto>? mergeDocuments;

  UploadedDocumentEntity({
    this.documentName,
    this.documentNumber,
    this.documentId,
    this.mergeDocuments,
  });

  UploadedDocumentEntity copyWith({
    String? documentName,
    String? documentNumber,
    int? documentId,
    List<MergeDocumentDto>? mergeDocuments,
  }) {
    return UploadedDocumentEntity(
      documentName: documentName ?? this.documentName,
      documentNumber: documentNumber ?? this.documentNumber,
      documentId: documentId ?? this.documentId,
      mergeDocuments: mergeDocuments ?? this.mergeDocuments,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'documentName': documentName,
      'documentNumber': documentNumber,
      'documentId': documentId,
      
    };
  }

  factory UploadedDocumentEntity.fromJson(Map<String, dynamic> json) {
    return UploadedDocumentEntity(
      documentName: json['documentName'],
      documentNumber: json['documentNumber'],
      documentId: json['documentId'],
    );
  }

  @override
  toString() {
    return 'UploadedDocumentEntity{documentName: $documentName, documentNumber: $documentNumber, documentId: $documentId}';
  }
}
