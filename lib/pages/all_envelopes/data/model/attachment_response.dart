import '../../domain/entities/attachment_entity.dart';

class AttachmentResponse {
  bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  List<IndividualAttachmentResponse>? response;

  AttachmentResponse(
      {this.isSuccess, this.messages, this.errorCode, this.response});

  AttachmentResponse.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    messages = json['Messages'].cast<String>();
    errorCode = json['ErrorCode'];
    if (json['Response'] != null) {
      response = <IndividualAttachmentResponse>[];
      json['Response'].forEach((v) {
        response!.add(new IndividualAttachmentResponse.fromJson(v));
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

  AttachmentEntity toEntity() {
    return AttachmentEntity(
        isSuccess: isSuccess ?? false,
        messages: messages ?? [],
        errorCode: errorCode ?? 0,
        response: response
                ?.map((response) => IndividualAttachmentEntity(
                    documentId: response.documentID ?? 0,
                    noOfPages: response.noOfPages ?? 0,
                    attachmentName: response.attachmentName ?? '',
                    base64FileData: response.base64FileData ?? '',
                    fileSize: response.fileSize ?? 0.0,
                    uploadedBy: response.uploadedBy ?? 0,
                    uploadedDate: response.uploadedDate ?? '',
                    description: response.description ?? '',
                    uploaderName: response.uploaderName ?? ''))
                .toList() ??
            []);
  }
}

class IndividualAttachmentResponse {
  int? documentID;
  int? noOfPages;
  String? attachmentName;
  String? base64FileData;
  double? fileSize;
  String? description;
  int? uploadedBy;
  String? uploaderName;
  String? uploadedDate;

  IndividualAttachmentResponse(
      {required this.documentID,
      required this.noOfPages,
      required this.attachmentName,
      required this.base64FileData,
      required this.fileSize,
      required this.description,
      required this.uploadedBy,
      required this.uploaderName,
      required this.uploadedDate});

  IndividualAttachmentResponse.fromJson(Map<String, dynamic> json) {
    documentID = json['DocumentID'];
    noOfPages = json['NoOfPages'];
    attachmentName = json['AttachmentName'];
    base64FileData = json['Base64FileData'];
    fileSize = json['FileSize'];
    description = json['Description'] != null ? json['Description'] : '';
    uploadedBy = json['UploadedBy'];
    uploaderName = json['UploaderName'];
    uploadedDate = json['UploadedDate'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DocumentId'] = this.documentID;
    data['NoOfPages'] = this.noOfPages;
    data['AttachmentName'] = this.attachmentName;
    data['Base64FileData'] = this.base64FileData;
    data['FileSize'] = this.fileSize;
    data['Description'] = this.description ?? '';
    data['UploadedBy'] = this.uploadedBy;
    data['UploaderName'] = this.uploaderName;
    data['UploadedDate'] = this.uploadedDate;
    return data;
  }
}
