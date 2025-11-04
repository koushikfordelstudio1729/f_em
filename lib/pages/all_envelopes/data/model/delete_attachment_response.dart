import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/delete_attachment_entity.dart';

class DeleteAttachmentModel {
  final bool isSuccess;
  final List<String>? messages;
  final int? errorCode;
  final dynamic resposne;

  DeleteAttachmentModel({required this.isSuccess, required this.messages, required this.errorCode, required this.resposne});

  factory DeleteAttachmentModel.fromJson(Map<String, dynamic> json){
    return DeleteAttachmentModel(
      isSuccess: json['IsSuccess'], 
      messages: json['Messages'].cast<String>(), 
      errorCode: json['ErrorCode'], 
      resposne: json['Response']);
  }

  Map<String, dynamic> toJson(){
    return{
      'IsSuccess': isSuccess,
      'Messages': messages,
      'ErrorCode': errorCode,
      'Response': resposne,
    };
  }

  DeleteAttachmentEntity toEntity(){
    return DeleteAttachmentEntity(
      isSuccess: isSuccess, 
      messages: messages, 
      errorCode: errorCode, 
      response: resposne,
      );
  }
}