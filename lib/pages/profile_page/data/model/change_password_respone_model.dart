

import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_entity.dart';

class ChangePasswordResponeModel {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final bool response;

  ChangePasswordResponeModel({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.response,
  });

  // A factory constructor to create an instance from JSON
  factory ChangePasswordResponeModel.fromJson(Map<String, dynamic> json) {
    return ChangePasswordResponeModel(
      isSuccess: json['IsSuccess'] as bool,
      messages: List<String>.from(json['Messages']),
      errorCode: json['ErrorCode'] as int,
      response: json['Response'] as bool,
    );
  }

  // A method to convert the model to JSON
  Map<String, dynamic> toJson() {
    return {
      'isSuccess': isSuccess,
      'messages': messages,
      'errorCode': errorCode,
      'response': response,
    };
  }

    ChangePasswordEntity toEntity()
    {
     return ChangePasswordEntity(isSuccess: isSuccess, messages: messages);
    }


}