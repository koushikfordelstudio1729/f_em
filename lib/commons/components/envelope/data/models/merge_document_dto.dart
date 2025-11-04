import 'package:em_signer_flutter/commons/utils/utils.dart';

class MergeDocumentDto {
  final String base64FileData;
  final String documentName;

  MergeDocumentDto({
    required this.base64FileData,
    required this.documentName,
  });

  MergeDocumentDto copyWith({
    String? base64FileData,
    String? documentName,
  }) {
    return MergeDocumentDto(
      base64FileData: base64FileData ?? this.base64FileData,
      documentName: documentName ?? this.documentName,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'FileData': base64FileData,
      'DocumentName': Utils.sanitizeFileName(documentName),
    };

    return data;
  }
}
