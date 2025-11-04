// CreateAccountDatasource

class CreateAccountResponse {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final int response;
  final String? accessToken;

  CreateAccountResponse({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.response,
    required this.accessToken,
  });

  factory CreateAccountResponse.fromJson(Map<String, dynamic> json, String? accessToken) {
    return CreateAccountResponse(
      isSuccess: json['IsSuccess'] ?? false,
      messages: List<String>.from(json['Messages'] ?? []),
      errorCode: json['ErrorCode'] ?? 0,
      response: json['Response'] ?? 0,
      accessToken: accessToken ?? '',
    );
  }

  @override
  String toString(){
    return 'CreateAccountResponse(isSuccess: $isSuccess, messages: $messages, errorCode: $errorCode, response: $response)';
  }
}
