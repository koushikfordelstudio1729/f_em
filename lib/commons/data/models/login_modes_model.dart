import 'package:em_signer_flutter/commons/domain/entities/login_authentication_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/login_modes_entity.dart';

import 'login_authentication_model.dart';
import 'subscriber_idp.dart';

class LoginModesModel {
  final int subscriberID;
  final String? name;
  final int parentID;
  final List<LoginAuthenticationModel> loginAuthentication;
  final SubscriberIDP? subscriberIdp;

  LoginModesModel({
    this.subscriberID = 0,
    this.name,
    this.parentID = 0,
    this.loginAuthentication = const [],
    this.subscriberIdp,
  });

  Map<String, dynamic> toJson() {
    return {
      'SubscriberID': subscriberID,
      'Name': name,
      'ParentID': parentID,
      'LoginAuthentication':
          loginAuthentication.map((auth) => auth.toJson()).toList(),
      'SubscriberIDP': subscriberIdp?.toJson(),
    };
  }

  factory LoginModesModel.fromJson(Map<String, dynamic> json) {
    var authList = json['LoginAuthentication'] as List;
    List<LoginAuthenticationModel> loginAuth;

    loginAuth = authList
        .map((item) =>
            LoginAuthenticationModel.fromJson(item as Map<String, dynamic>))
        .toList();

    return LoginModesModel(
      subscriberID: json['SubscriberID'] as int,
      name: json['Name'] as String?,
      parentID: json['ParentID'] as int,
      loginAuthentication: loginAuth,
      subscriberIdp: json['SubscriberIDP'] != null
          ? SubscriberIDP.fromJson(
              json['SubscriberIDP'] as Map<String, dynamic>)
          : null,
    );
  }

  List<LoginAuthenticationEntity> convertModelToEntity(
      List<LoginAuthenticationModel> loginAuthenticationModelList) {
    return loginAuthenticationModelList
        .map((model) => model.toEntity())
        .toList();
  }

  LoginModesEntity toEntity() {
    return LoginModesEntity(
      subscriberId: subscriberID.toString(),
      name: name,
      loginauthentication: convertModelToEntity(loginAuthentication),
      subscriberIDP: subscriberIdp?.toEntity(),
    );
  }
}
