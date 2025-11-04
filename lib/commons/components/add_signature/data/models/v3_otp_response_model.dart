import 'package:em_signer_flutter/commons/components/add_signature/domain/entities/v3_otp_response_entity.dart';

class V3OtpResponseModel {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final String? authId;
  final String? nonce;

  V3OtpResponseModel({
    this.isSuccess = false,
    this.messages = const [],
    this.errorCode = 0,
    this.authId,
    this.nonce,
  });

  V3OtpResponseModel copyWith({
    bool? isSuccess,
    List<String>? messages,
    int? errorCode,
    String? authId,
    String? nonce,
  }) {
    return V3OtpResponseModel(
      isSuccess: isSuccess ?? this.isSuccess,
      messages: messages ?? this.messages,
      errorCode: errorCode ?? this.errorCode,
      authId: authId ?? this.authId,
      nonce: nonce ?? this.nonce,
    );
  }

  @override
  String toString() {
    return 'V3OtpResponseModel(isSuccess: $isSuccess, messages: $messages, errorCode: $errorCode, authId: $authId, nonce: $nonce)';
  }

  factory V3OtpResponseModel.fromJson(Map<String, dynamic> json) {
    return V3OtpResponseModel(
      isSuccess: json['IsSuccess'],
      messages:
          (json['Messages'] as List<dynamic>).map((m) => m.toString()).toList(),
      errorCode: json['ErrorCode'],
      authId: json['Response']['AuthId'],
      nonce: json['Response']['Nonce'],
    );
  }

  V3OtpResponseEntity toEntity() {
    return V3OtpResponseEntity(
      isSuccess: isSuccess,
      messages: messages,
      errorCode: errorCode,
      authId: authId,
      nonce: nonce,
    );
  }
}
