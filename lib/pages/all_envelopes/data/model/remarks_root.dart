import 'package:em_signer_flutter/pages/all_envelopes/data/model/remarks_respose_model.dart';

import '../../domain/entities/remarks_root_entity.dart';

class RemarksRoot{
  final bool isSuccess;
  final List<String> messages;
  final dynamic errorCode;
  final RemarksResposeModel? response;
  
  RemarksRoot({required this.isSuccess, required this.errorCode, required  this.messages, required this.response});

  Map<String, dynamic> toJson(){
    return{
      'IsSuccess': isSuccess,
      'Messages': messages,
      'ErrorCode': errorCode,
      'Response': response,
    };
  }
  factory RemarksRoot.fromJson(Map<String, dynamic> json){
    return RemarksRoot(
      isSuccess: json['IsSuccess'],
      errorCode: json['ErrorCode'],
      messages: (json['Messages'] as List?)!.map((dynamic e) => e as String).toList(),
      response: json['Response'] != null ? RemarksResposeModel.fromJson(json['Response']): null,
    
    );
  }

  RemarksRootEntity toEntity(){
    return RemarksRootEntity(
      isSuccess: isSuccess,
      messages: messages,
      errorcode: errorCode,
      remarksResponseEntity: response?.toEntity(),
      
    ); 
  }
}