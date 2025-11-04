class TokenEntity {
  final String token;
  final String? userId;
  final bool isPasswordUpdated;
  final bool isPasswordCompliant;
  final int errorCode;

  TokenEntity({
    required this.token,
    this.userId = '',
    required this.isPasswordUpdated,
    required this.isPasswordCompliant,
    required this.errorCode,
  });

  // Serialization method
  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'userId': userId,
      'isPasswordUpdated': isPasswordUpdated,
      'isPasswordCompliant': isPasswordCompliant,
      'errorCode': errorCode,
    };
  }

  // Deserialization method
  factory TokenEntity.fromJson(Map<String, dynamic> json) {
    return TokenEntity(
      token: json['token'],
      userId: json['userId'],
      isPasswordUpdated: json['isPasswordUpdated'],
      isPasswordCompliant: json['isPasswordCompliant'],
      errorCode: json['errorCode'],
    );
  }

  @override
  String toString() {
    return 'TokenEntity(token: $token, userId: $userId, isPasswordUpdated: $isPasswordUpdated, isPasswordCompliant: $isPasswordCompliant, errorCode: $errorCode)';
  }
}
