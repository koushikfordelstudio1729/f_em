// {
//     "IsSuccess": false,
//     "Messages": [
//         "OTP Validation failed !"
//     ],
//     "ErrorCode": 0,
//     "Response": false
// }

class GetEsignStatusResponseModel {
  final bool isSuccess;
  final List<String>? messages;
  final int errorCode;
  final ESignResponse response;

  GetEsignStatusResponseModel({
    this.isSuccess = false,
    this.messages = const [],
    this.errorCode = 0,
    this.response = const ESignResponse(),
  });

  GetEsignStatusResponseModel copyWith({
    bool? isSuccess,
    List<String>? messages,
    int? errorCode,
    ESignResponse? response,
  }) {
    return GetEsignStatusResponseModel(
      isSuccess: isSuccess ?? this.isSuccess,
      messages: messages ?? this.messages,
      errorCode: errorCode ?? this.errorCode,
      response: response ?? this.response,
    );
  }

  @override
  String toString() {
    return 'GetEsignStatusResponseModel(isSuccess: $isSuccess, messages: $messages, errorCode: $errorCode, response: $response)';
  }

  factory GetEsignStatusResponseModel.fromJson(Map<String, dynamic> json) {
    return GetEsignStatusResponseModel(
      isSuccess: json['IsSuccess'],
      messages: (json['Messages'] as List<dynamic>?)
          ?.map((m) => m.toString())
          .toList(),
      errorCode: json['ErrorCode'],
      response: ESignResponse.fromJson(json['Response']),
    );
  }
}

class ESignResponse {
  final String? status;
  final String? errorMessage;

  const ESignResponse({
    this.status,
    this.errorMessage,
  });

  ESignResponse copyWith({
    String? status,
    String? errorMessage,
  }) {
    return ESignResponse(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  String toString() {
    return 'ESignResponse(status: $status, errorMessage: $errorMessage)';
  }

  factory ESignResponse.fromJson(Map<String, dynamic> json) {
    return ESignResponse(
      status: json['status'],
      errorMessage: json['ErrorMessage'],
    );
  }
}
