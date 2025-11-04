class DraftsDetailsEntity {

  bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  List<DraftsEntity>? response;

  DraftsDetailsEntity({this.isSuccess, this.messages, this.errorCode, this.response});

   DraftsDetailsEntity.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    messages = json['Messages'].cast<String>();
    errorCode = json['ErrorCode'];
    if (json['Response'] != null) {
      response = <DraftsEntity>[];
      json['Response'].forEach((v) {
        response!.add(DraftsEntity.fromJson(v));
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

}

class DraftsEntity {
  String? base64FileData;
  String? documentName;
  bool? isPasswordProtected;

  DraftsEntity({this.base64FileData, this.documentName, this.isPasswordProtected});

  DraftsEntity.fromJson(Map<String, dynamic> json) {
    base64FileData = json['Base64FileData'];
    documentName = json['DocumentName'];
    isPasswordProtected = json['IsPasswordProtected'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data =  new Map<String, dynamic>();
    data['Base64FileData'] = base64FileData;
    data['DocumentName'] = documentName;
    data['IsPasswordProtected'] = isPasswordProtected;
    return data;
  }
}