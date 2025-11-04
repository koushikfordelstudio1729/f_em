import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_details_entity.dart';

class DocumentDetailsResponse {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final List<IndividualResponse> response;

	DocumentDetailsResponse({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.response,});

	factory DocumentDetailsResponse.fromJson(Map<String, dynamic> json) {
    return DocumentDetailsResponse(
      isSuccess: json['IsSuccess'] ?? false,
      messages: List<String>.from(json['Messages'] ?? []),
      errorCode: json['ErrorCode'] ?? 0,
      response: (json['Response'] as List<dynamic>?)
              ?.map((e) => IndividualResponse.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

	Map<String, dynamic> toJson() {
		return {
      'IsSuccess': isSuccess,
      'Messages': messages,
      'ErrorCode': errorCode,
      'Response': response.map((e) => e.toJson()).toList(),
    };
	}

  DocumentDetailsEntity toEntity(){
    return DocumentDetailsEntity(
      isSuccess: isSuccess, 
      messages: messages, 
      errorCode: errorCode, 
      response: response.map((doc) => doc.toEntity()).toList(),
    );
  }
  
}

class IndividualResponse{
  String? documentName;
  String? base64FileData;
  int? documentId;
  bool? isAttachment;

	IndividualResponse({this.documentName,
      this.base64FileData,
      this.documentId,
      this.isAttachment});

	IndividualResponse.fromJson(Map<String, dynamic> json) {
		documentName = json['DocumentName'];
    base64FileData = json['Base64FileData'];
    documentId = json['DocumentId'];
    isAttachment = json['IsAttachment'];
	}

  IndividulEntity toEntity(){
    return IndividulEntity(
        documentId: documentId!,
        documentName: documentName!,
        base64FileData: base64FileData!,
        isAttachment: isAttachment!,
      );
  }

	Map<String, dynamic> toJson() {
		final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DocumentName'] = this.documentName;
    data['Base64FileData'] = this.base64FileData;
    data['DocumentId'] = this.documentId;
    data['IsAttachment'] = this.isAttachment;
    return data;
	}

}