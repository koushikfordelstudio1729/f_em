import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/pdf_file_entity.dart';

class PDFDocumentModel {
  final String? documentName;
  final String? base64FileData;
  final int? documentId;
  final bool? isAttachment;

  PDFDocumentModel({
    this.documentName,
    this.base64FileData,
    this.documentId,
    this.isAttachment,
  });

  factory PDFDocumentModel.fromJson(Map<String, dynamic> json) {
    return PDFDocumentModel(
      documentName: Utils.getValue<String>(json, 'DocumentName') ?? '',
      base64FileData: Utils.getValue<String>(json, 'Base64FileData') ?? '',
      documentId: Utils.getValue<int>(json, 'DocumentId') ?? 0,
      isAttachment: Utils.getValue<bool>(json, 'IsAttachment') ?? false,
    );
  }

  PdfFileEntity toEntity() {
    return PdfFileEntity(
      documentName: documentName ?? '',
      base64FileData: base64FileData ?? '',
      documentId: documentId ?? 0,
      isAttachment: isAttachment ?? false,
    );
  }
}
