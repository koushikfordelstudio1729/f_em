import 'package:em_signer_flutter/commons/domain/entities/login_authentication_entity.dart';

class LoginAuthenticationModel {
  final int? loginID;
  final String? loginType;
  final int? subscriberID;

  LoginAuthenticationModel({
    this.loginID,
    this.loginType,
    this.subscriberID,
  });

  Map<String, dynamic> toJson() {
    return {
      'LoginID': loginID,
      'LoginType': loginType,
      'SubscriberID': subscriberID,
    };
  }

  factory LoginAuthenticationModel.fromJson(Map<String, dynamic> json) {
    return LoginAuthenticationModel(
      loginID: json['LoginID'] as int?,
      loginType: json['LoginType'] as String?,
      subscriberID: json['SubscriberID'] as int?,
    );
  }

  LoginAuthenticationEntity toEntity() {
    return LoginAuthenticationEntity(
      loginId: loginID,
      loginType: loginType,
      subscriberId: subscriberID,
    );
  }
}
