class PdfFileEntity {
  String? documentName;
  String? base64FileData;
  int? documentId;
  bool? isAttachment;

  PdfFileEntity({
    required this.documentName,
    required this.base64FileData,
    required this.documentId,
    required this.isAttachment,
  });

  PdfFileEntity copyWith({
    String? documentName,
    String? base64FileData,
    int? documentId,
    bool? isAttachment,
  }) {
    return PdfFileEntity(
      documentName: documentName ?? this.documentName,
      base64FileData: base64FileData ?? this.base64FileData,
      documentId: documentId ?? this.documentId,
      isAttachment: isAttachment ?? this.isAttachment,
    );
  }

  @override
  String toString() {
    return 'PdfFileEntity(documentName: $documentName, base64FileData: $base64FileData, documentId: $documentId, isAttachment: $isAttachment)';
  }
}
