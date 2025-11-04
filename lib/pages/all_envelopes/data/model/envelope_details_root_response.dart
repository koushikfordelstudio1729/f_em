import 'package:em_signer_flutter/pages/all_envelopes/data/model/envelope_details_response.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_root_details_entity.dart';

class EnvelopeDetailsRootResponse {

 final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final EnvelopeDetailsResponse response;


  EnvelopeDetailsRootResponse({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.response,
  });
factory EnvelopeDetailsRootResponse.fromJson(Map<String, dynamic> json) {
    return EnvelopeDetailsRootResponse(
      isSuccess: json['IsSuccess'] as bool,
      messages: (json['Messages'] as List).map((e) => e as String).toList(),
      errorCode: json['ErrorCode'] as int,
      response: EnvelopeDetailsResponse.fromJson(json['Response'] as Map<String, dynamic>),
    );
  }

   Map<String, dynamic> toJson() {
    return {
      'IsSuccess': isSuccess,
      'Messages': messages,
      'ErrorCode': errorCode,
      'Response': response.toJson(),
    };
  }
  EnvelopeRootDetailsEntity toEntity() {
    return EnvelopeRootDetailsEntity(
      isSuccess: isSuccess,
      messages: messages,
      errorCode: errorCode,
      response: response.toEntity(),
    );
  }

  factory EnvelopeDetailsRootResponse.fromEntity(EnvelopeRootDetailsEntity entity) {
    return EnvelopeDetailsRootResponse(
      isSuccess: entity.isSuccess,
      messages: entity.messages,
      errorCode: entity.errorCode,
      response: EnvelopeDetailsResponse.fromEntity(entity.response),
    );
  }
}

