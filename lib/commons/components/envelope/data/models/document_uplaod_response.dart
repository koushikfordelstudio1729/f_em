import 'package:em_signer_flutter/commons/components/envelope/domain/entities/uploaded_document_entity.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';

class DocumentUplaodResponse {
  final int documentId;
  final String documentName;
  final String documentNumber;

  DocumentUplaodResponse({
    required this.documentId,
    required this.documentName,
    required this.documentNumber,
  });

  factory DocumentUplaodResponse.fromJson(Map<String, dynamic> json) {
    return DocumentUplaodResponse(
      documentId: Utils.getValue<int>(json, 'DocumentID') ?? 0,
      documentName: Utils.getValue<String>(json, 'DocumentName') ?? '',
      documentNumber: Utils.getValue<String>(json, 'DocumentNumber') ?? '',
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'DocumentID': documentId,
      'DocumentName': documentName,
      'DocumentNumber': documentNumber,
    };
  }

  UploadedDocumentEntity toEntity() {
    return UploadedDocumentEntity(
      documentId: documentId,
      documentName: documentName,
      documentNumber: documentNumber,
    );
  }
}

// class ApiResponse {
//   final List<DocumentUplaodResponse> response;

//   ApiResponse({
//     required this.response,
//   });

//   // From JSON
//   factory ApiResponse.fromJson(Map<String, dynamic> json) {
//     var list = json['Response'] as List;
//     List<DocumentUplaodResponse> responseList =
//         list.map((item) => DocumentUplaodResponse.fromJson(item)).toList();

//     return ApiResponse(
//       response: responseList,
//     );
//   }
// }
