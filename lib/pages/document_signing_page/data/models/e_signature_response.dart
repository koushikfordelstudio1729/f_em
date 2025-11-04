// {
//     "IsSuccess": true,
//     "Messages": [
//         "Workflow signed successfully"
//     ],
//     "ErrorCode": 0,
//     "Response": true
// }

class ESignatureResponse {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final bool response;

  ESignatureResponse({
    this.isSuccess = false,
    this.messages = const [],
    this.errorCode = 0,
    this.response = false,
  });

  ESignatureResponse copyWith({
    bool? isSuccess,
    List<String>? messages,
    int? errorCode,
    bool? response,
  }) {
    return ESignatureResponse(
      isSuccess: isSuccess ?? this.isSuccess,
      messages: messages ?? this.messages,
      errorCode: errorCode ?? this.errorCode,
      response: response ?? this.response,
    );
  }

  @override
  String toString() {
    return 'ESignatureResponse(isSuccess: $isSuccess, messages: $messages, errorCode: $errorCode, response: $response)';
  }

  Map<String, dynamic> toJson() => {
        'IsSuccess': isSuccess,
        'Messages': messages,
        'ErrorCode': errorCode,
        'Response': response,
      };

  factory ESignatureResponse.fromJson(Map<String, dynamic> json) =>
      ESignatureResponse(
        isSuccess: json['IsSuccess'],
        messages: (json['Messages'] as List<dynamic>)
            .map((m) => m.toString())
            .toList(),
        errorCode: json['ErrorCode'],
        response: json['Response'],
      );
}
