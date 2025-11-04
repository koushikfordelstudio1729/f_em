import '../../../login_page/domain/entities/login_with_mobile_otp_entity.dart';

class LoginWithMobileOTPModel{
  bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  int? response;
  LoginWithMobileOTPModel({
    this.isSuccess,
    this.messages,
    this.errorCode,
    this.response,
  });

  factory LoginWithMobileOTPModel.fromJson(Map<String, dynamic> json) {
    return LoginWithMobileOTPModel(
      isSuccess: json['IsSuccess'] as bool?,
      messages: List<String>.from(json['Messages']),
      errorCode: json['ErrorCode'] as int?,
      response: json['Response'] as int?,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'IsSuccess': isSuccess,
      'Messages': messages,
      'ErrorCode': errorCode,
      'Response': response,
    };
  }
  LoginWithMobileOTPEntity toEntity() {
    return LoginWithMobileOTPEntity(
      isSuccess: isSuccess ?? false,
      messages: messages ?? [],
      errorCode: errorCode ?? 0,
      response: response ?? 0,
    );
  }


}