class V3OtpResponseEntity {
  final bool isSuccess;
  final List<String> messages;
  final int errorCode;
  final String? authId;
  final String? nonce;

  V3OtpResponseEntity({
    this.isSuccess = false,
    this.messages = const [],
    this.errorCode = 0,
    this.authId,
    this.nonce,
  });

  V3OtpResponseEntity copyWith({
    bool? isSuccess,
    List<String>? messages,
    int? errorCode,
    String? authId,
    String? nonce,
  }) {
    return V3OtpResponseEntity(
      isSuccess: isSuccess ?? this.isSuccess,
      messages: messages ?? this.messages,
      errorCode: errorCode ?? this.errorCode,
      authId: authId ?? this.authId,
      nonce: nonce ?? this.nonce,
    );
  }

  @override
  String toString() {
    return 'V3OtpResponseEntity(isSuccess: $isSuccess, messages: $messages, errorCode: $errorCode, authId: $authId, nonce: $nonce)';
  }
}