import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/drafts_details_entity.dart';

class DarftsDocumentDetailsModel {
  bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  List<DraftsResponse>? response;

  DarftsDocumentDetailsModel(
      {this.isSuccess, this.messages, this.errorCode, this.response});

  DarftsDocumentDetailsModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    messages = json['Messages'].cast<String>();
    errorCode = json['ErrorCode'];
    if (json['Response'] != null) {
      response = <DraftsResponse>[];
      json['Response'].forEach((v) {
        response!.add(DraftsResponse.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['Messages'] = this.messages;
    data['ErrorCode'] = this.errorCode;
    if (this.response != null) {
      data['Response'] = this.response!.map((v) => v.toJson()).toList();
    }
    return data;
  }

  DraftsDetailsEntity toEntity() {
    return DraftsDetailsEntity(
      isSuccess: isSuccess,
      messages: messages,
      errorCode: errorCode,
      response: response?.map((r) => r.toEntity()).toList(),
    );
  }
}

class DraftsResponse {
  String? base64FileData;
  String? documentName;
  bool? isPasswordProtected;

  DraftsResponse(
      {this.base64FileData, this.documentName, this.isPasswordProtected});

  DraftsResponse.fromJson(Map<String, dynamic> json) {
    base64FileData = json['Base64FileData'];
    documentName = json['DocumentName'];
    isPasswordProtected = json['IsPasswordProtected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Base64FileData'] = this.base64FileData;
    data['DocumentName'] = this.documentName;
    data['IsPasswordProtected'] = this.isPasswordProtected;
    return data;
  }

  DraftsEntity toEntity() {
    return DraftsEntity(
        base64FileData: base64FileData,
        documentName: documentName,
        isPasswordProtected: isPasswordProtected);
  }
}
