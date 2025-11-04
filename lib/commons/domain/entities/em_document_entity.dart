class EMDocumentEntity {
  final String documentId;
  final String title;
  final String status;
  final DateTime? createdDate;
  final String fileData; // base64 of pdf
  final int sectionIndex;

  final String? articleCode;
  final String? stampDutyAmount;
  final String? considerationPrice;

  EMDocumentEntity({
    required this.documentId,
    required this.title,
    required this.status,
    this.createdDate,
    required this.fileData,
    this.articleCode,
    this.stampDutyAmount,
    this.considerationPrice,
    this.sectionIndex = 0,
  });

  @override
  String toString() {
    return 'EMDocumentEntity(documentId: $documentId, title: $title, status: $status, createdDate: $createdDate, fileData: $fileData, articleCode: $articleCode, stampDutyAmount: $stampDutyAmount, considerationPrice: $considerationPrice, sectionIndex: $sectionIndex)';
  }

  EMDocumentEntity copyWith({
    String? documentId,
    String? title,
    String? status,
    DateTime? createdDate,
    String? fileData,
    String? articleCode,
    String? stampDutyAmount,
    String? considerationPrice,
    int? sectionIndex,
  }) {
    return EMDocumentEntity(
      documentId: documentId ?? this.documentId,
      title: title ?? this.title,
      status: status ?? this.status,
      createdDate: createdDate ?? this.createdDate,
      fileData: fileData ?? this.fileData,
      articleCode: articleCode ?? this.articleCode,
      stampDutyAmount: stampDutyAmount ?? this.stampDutyAmount,
      considerationPrice: considerationPrice ?? this.considerationPrice,
      sectionIndex: sectionIndex ?? this.sectionIndex,
    );
  }

  /// Serialization method
  Map<String, dynamic> toJson() {
    return {
      'documentId': documentId,
      'title': title,
      'status': status,
      'createdDate': createdDate!.toIso8601String(),
      'fileData': fileData,
      'articleCode': articleCode,
      'stampDutyAmount': stampDutyAmount,
      'considerationPrice': considerationPrice,
      'sectionIndex': sectionIndex,
    };
  }

  /// Deserialization method
  factory EMDocumentEntity.fromJson(Map<String, dynamic> json) {
    return EMDocumentEntity(
      documentId: json['documentId'],
      title: json['title'],
      status: json['status'],
      createdDate: DateTime.parse(json['createdDate']),
      fileData: json['fileData'],
      articleCode: json['articleCode'],
      stampDutyAmount: json['stampDutyAmount'],
      considerationPrice: json['considerationPrice'],
      sectionIndex: json['sectionIndex'],
    );
  }
}
