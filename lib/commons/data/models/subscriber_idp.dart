import 'package:em_signer_flutter/commons/domain/entities/subscriber_idp_entity.dart';

class SubscriberIDP {
  final String? Issuer;
  final String? LoginURL;
  final int? LoginRequest;
  final String? LogoutURL;
  final int? LogoutRequest;

  SubscriberIDP({this.Issuer, this.LoginURL, this.LoginRequest, this.LogoutURL, this.LogoutRequest});

  Map<String, dynamic> toJson(){
    return{
        'Issuer': Issuer,
        'LoginURL': LoginURL,
        'LoginRequest': LoginRequest,
        'LogoutURL': LoginURL,
        'LogoutRequest': LogoutRequest,
    };
  }

  factory SubscriberIDP.fromJson(Map<String, dynamic> json){
    return SubscriberIDP(
      Issuer: json['Issuer'],
      LoginURL: json['LoginURL'],
      LoginRequest: json['LoginRequest'],
      LogoutURL: json['LogoutURL'],
      LogoutRequest: json['LogoutRequest']
    );
  }

  SubscriberIdpEntity toEntity(){
    return SubscriberIdpEntity(
      Issuer: Issuer,
      loginURL: LoginURL,
      loginRequest: LoginRequest.toString(),
      logoutURL: LogoutURL,
      logoutRequest: LogoutRequest.toString(),
    );
  }

}