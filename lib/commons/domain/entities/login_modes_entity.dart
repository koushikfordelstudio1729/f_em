import 'package:em_signer_flutter/commons/domain/entities/login_authentication_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/subscriber_idp_entity.dart';

class LoginModesEntity {
  final String? subscriberId;
  final String? name;
  final List<LoginAuthenticationEntity>? loginauthentication;
  final SubscriberIdpEntity? subscriberIDP;

  LoginModesEntity(
      {this.subscriberId,
      this.name,
      this.loginauthentication,
      this.subscriberIDP});

  @override
  String toString() {
    return 'LoginModesEntity(subscriberId: $subscriberId, name: $name, loginauthentication: $loginauthentication, subscriberIDP : $subscriberIDP)';
  }

  LoginModesEntity copyWith({
    String? subscriberId,
    String? name,
    List<LoginAuthenticationEntity>? loginauthentication,
    SubscriberIdpEntity? subsciberIDP,
  }) {
    return LoginModesEntity(
      subscriberId: subscriberId ?? this.subscriberId,
      name: name ?? this.name,
      loginauthentication: loginauthentication ?? this.loginauthentication,
      subscriberIDP: subsciberIDP ?? subscriberIDP,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'subscriberId': subscriberId,
      'name': name,
      'loginAuthentication': loginauthentication,
      'subscriberIDP': subscriberIDP,
    };
  }

  factory LoginModesEntity.fromJson(Map<String, dynamic> json) {
    return LoginModesEntity(
        subscriberId: json['subscriberId'],
        name: json['name'],
        loginauthentication: json['loginAuthentication'],
        subscriberIDP: json['subscriberIDP']);
  }
}
