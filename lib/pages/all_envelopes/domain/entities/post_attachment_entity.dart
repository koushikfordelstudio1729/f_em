class PostAttachmentEntity {
  bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  String? response;

  PostAttachmentEntity({required this.isSuccess, required this.messages, required this.errorCode, required this.response});

  factory PostAttachmentEntity.fromJson(Map<String, dynamic> json){
    return PostAttachmentEntity(
      isSuccess: json['IsSuccess'] ?? false, 
      messages: json['Messages'] != null? List<String>.from(json['Messages']):[],
      errorCode: json['ErrorCode'], 
      response: json['Response']
      );
  }

  Map<String, dynamic> toJson(){

    return {
      'IsSuccess': isSuccess,
      'Messages': messages,
      'ErrorCode': errorCode,
      'Response': response,
    };
  }
}