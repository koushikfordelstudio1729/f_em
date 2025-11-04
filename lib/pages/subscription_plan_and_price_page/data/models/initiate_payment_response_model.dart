import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/initiate_payment_response_entity.dart';

import '../../../../commons/utils/utils.dart';
import 'initiate_payment_response.dart';

class InitiatePaymentResponseModel {
  bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  InitiatePaymentResponse? response;

  InitiatePaymentResponseModel({
    this.isSuccess, this.messages, this.errorCode, this.response
  });

  Map<String, dynamic> toJson(){
    return{
      'IsSuccess': isSuccess,
      'Messages': messages,
      'ErrorCode': errorCode,
      'Response': response,
    };
  }

  factory InitiatePaymentResponseModel.fromJson(Map<String, dynamic> json){
    return InitiatePaymentResponseModel(
      isSuccess: Utils.getValue<bool>(json, 'IsSuccess'),
      messages: (json['Messages'] as List<dynamic>?)
          ?.map((m) => m.toString())
          .toList(),
      errorCode: Utils.getValue<int>(json, 'ErrorCode'),
      response: json['Response'] != null 
          ? InitiatePaymentResponse.fromJson(json['Response'] as Map<String, dynamic>)
          : null

    );
  }

  InitiatePaymentResponseEntity toEntity(){
    return InitiatePaymentResponseEntity(
      isSuccess: isSuccess ?? false, 
      messages: messages ?? messages, 
      errorCode: errorCode ?? 0, 
      paymentEntity: response?.toEntity());
  }

}