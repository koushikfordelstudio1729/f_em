import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';

class DocumentUploadDto {
  final int? documentId;
  final String base64FileData;
  final String documentName;
  final int? templateId;

  DocumentUploadDto({
    this.documentId,
    required this.base64FileData,
    required this.documentName,
    this.templateId,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'Base64FileData': base64FileData,
      'DocumentName': Utils.sanitizeFileName(documentName),
    };

    if (documentId != null) {
      data['DocumentId'] = documentId;
    }

    if (templateId != null) {
      data['TemplateId'] = templateId;
    }

    return data;
  }

  // Convert from EMDocumentEntity
  factory DocumentUploadDto.fromEmDocumentEntity(
      EMDocumentEntity document, int index, String envelopeName) {
    return DocumentUploadDto(
      base64FileData: document.fileData,
      documentName: index == 0 ? '$envelopeName.pdf' : document.title,
    );
  }

  factory DocumentUploadDto.fromTemplateState(EMDocumentEntity document,
      int templateId, int index, String envelopeName) {
    return DocumentUploadDto(
        base64FileData: document.fileData,
        documentName: index == 0 ? '$envelopeName.pdf' : document.title,
        templateId: templateId);
  }
}
