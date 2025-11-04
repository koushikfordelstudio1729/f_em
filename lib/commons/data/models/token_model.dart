import 'package:em_signer_flutter/commons/domain/entities/token_entity.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';

class TokenModel {
  final String authToken;
  final bool isPasswordUpdated;
  final bool isPasswordCompliant;
  final int errorCode;

  TokenModel({
    required this.authToken,
    required this.isPasswordUpdated,
    required this.isPasswordCompliant,
    required this.errorCode,
  });

  // Convert the response JSON to a TokenModel
  factory TokenModel.fromJson(Map<String, dynamic> json) {
    return TokenModel(
      authToken: Utils.getValue<String>(json, 'authToken') ?? '',
      isPasswordUpdated:
          Utils.getValue<bool>(json, 'isPasswordUpdated') ?? false,
      isPasswordCompliant:
          Utils.getValue<bool>(json, 'isPasswordCompliant') ?? false,
      errorCode: Utils.getValue<int>(json, 'errorCode') ?? 0,
    );
  }

  // Convert the Model to a Map (for local storage or POST requests)
  Map<String, dynamic> toJson() {
    return {
      'AuthToken': authToken,
      'IsPasswordUpdated': isPasswordUpdated,
      'IsPasswordCompliant': isPasswordCompliant,
      'ErrorCode': errorCode,
    };
  }

  // Convert TokenModel to TokenEntity for business logic use
  TokenEntity toEntity({String? userId}) {
    return TokenEntity(
      token: authToken,
      userId: userId,
      isPasswordUpdated: isPasswordUpdated,
      isPasswordCompliant: isPasswordCompliant,
      errorCode: errorCode,
    );
  }

  @override
  String toString() {
    return 'TokenModel{authToken: $authToken, isPasswordUpdated: $isPasswordUpdated, isPasswordCompliant: $isPasswordCompliant, errorCode: $errorCode}';
  }
}
