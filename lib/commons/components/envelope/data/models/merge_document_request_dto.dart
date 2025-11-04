import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_dto.dart';

class MergeDocumentRequestDto {
  final int documentId;
  final List<MergeDocumentDto> mergeDocumentList;

  MergeDocumentRequestDto({
    required this.documentId,
    required this.mergeDocumentList,
  });

  MergeDocumentRequestDto copyWith({
    int? documentId,
    List<MergeDocumentDto>? mergeDocumentList,
  }) {
    return MergeDocumentRequestDto(
      documentId: documentId ?? this.documentId,
      mergeDocumentList: mergeDocumentList ?? this.mergeDocumentList,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'DocumentId': documentId,
      'MergeDocumentList': mergeDocumentList.map((e) => e.toJson()).toList(),
    };

    return data;
  }
}
