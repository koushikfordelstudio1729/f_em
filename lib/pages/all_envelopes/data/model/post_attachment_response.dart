import '../../domain/entities/post_attachment_entity.dart';

class PostAttachmentResponse {

  bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  String? response;

  PostAttachmentResponse({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.response
  });

  PostAttachmentResponse.fromJson(Map<String, dynamic> json){
    isSuccess = json['IsSuccess'];
    messages = json['Messages'].cast<String>();
    errorCode = json['ErrorCode'];
    response = json['Response'];
  }

  Map<String, dynamic> toJson(){
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['Messages']  = this.messages;
    data['ErrorCode'] = this.errorCode;
    data['Response'] = this.response;

    return data;
  }

  PostAttachmentEntity toEntity(){

    return PostAttachmentEntity(
      isSuccess: isSuccess?? false,
      messages : messages ??[],
      errorCode: errorCode ?? 0,
      response: response ?? '',
    );

  }

}