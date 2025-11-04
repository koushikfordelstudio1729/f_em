class ForgotESignaturePinEntity {
  bool isSuccess;
  List<String> messages;
  int errorCode;
  int Response;

  ForgotESignaturePinEntity({
    required this.isSuccess,
    required this.messages,
    required this.errorCode,
    required this.Response,
  });

  ForgotESignaturePinEntity copyWith({
    bool? isSuccess,
    List<String>? messages,
    int? errorCode,
    int? Response,
  }) {
    return ForgotESignaturePinEntity(
      isSuccess: isSuccess ?? this.isSuccess,
      messages: messages ?? this.messages,
      errorCode: errorCode ?? this.errorCode,
      Response: Response ?? this.Response,
    );
  } 

  Map<String, dynamic> toJson() {
    return {
      'isSuccess': isSuccess,
      'messages': messages,
      'errorCode': errorCode,
      'Response': Response,
    };
  }

}