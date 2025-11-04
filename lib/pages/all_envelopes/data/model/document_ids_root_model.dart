import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_ids_entity.dart';

class DocumentIdsRootModel {
  bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  List<DocumentIdModel>? response;

  DocumentIdsRootModel({this.isSuccess, this.messages, this.errorCode, this.response});

  DocumentIdsRootModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    messages = json['Messages'].cast<String>();
    errorCode = json['ErrorCode'];
    if (json['Response'] != null) {
      response = <DocumentIdModel>[];
      json['Response'].forEach((v) {
        response!.add(new DocumentIdModel.fromJson(v));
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

  DocumentIdsEntity toEntity(){
    return DocumentIdsEntity(
      isSuccess: isSuccess ?? false,
      messages: messages ?? [],
      errorCode: errorCode ?? 0,
      response: response?.map((response) =>
         ResponseEntity(
          documentId: response.documentId ?? 0,
          documentName: response.documentName ?? '',
          subscriberId: response.subscriberId ?? 0,
        )
      ).toList() ?? [],

    );
  }
}

class DocumentIdModel {
  int? documentId;
  String? documentName;
  int? subscriberId;

  DocumentIdModel({this.documentId, this.documentName, this.subscriberId});

  DocumentIdModel.fromJson(Map<String, dynamic> json) {
    documentId = json['DocumentId'];
    documentName = json['DocumentName'];
    subscriberId = json['SubscriberId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DocumentId'] = this.documentId;
    data['DocumentName'] = this.documentName;
    data['SubscriberId'] = this.subscriberId;
    return data;
  }
}