import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/login_modes_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/login_response_entity.dart';

import 'token_entity.dart';

class LoginEntity {
  final String? emailId;
  final String? password;
  final String? office365AccessToken;
  final String? googleAccessToken;
  final DataRegionEntity? selectedRegion;
  final bool isFirstTimeLogin;
  final List<DataRegionEntity>? dataRegions;
  final TokenEntity? token;
  final LoginModesEntity? loginModesEntity;
  final LoginResponseEntity? loginResponseEntity;

  LoginEntity({
    this.emailId,
    this.password,
    this.office365AccessToken,
    this.googleAccessToken,
    this.isFirstTimeLogin = false,
    this.selectedRegion,
    this.dataRegions,
    this.token,
    this.loginResponseEntity,
    this.loginModesEntity,
  });

  LoginEntity copyWith({
    String? emailId,
    String? password,
    String? office365AccessToken,
    String? googleAccessToken,
    DataRegionEntity? selectedRegion,
    bool? isFirstTimeLogin,
    List<DataRegionEntity>? dataRegions,
    TokenEntity? token,
    LoginResponseEntity? loginResponseEntity,
    LoginModesEntity? loginModesEntity,
  }) {
    return LoginEntity(
      emailId: emailId ?? this.emailId,
      password: password ?? this.password,
      selectedRegion: selectedRegion ?? this.selectedRegion,
      office365AccessToken: office365AccessToken ?? this.office365AccessToken,
      googleAccessToken: googleAccessToken ?? this.googleAccessToken,
      dataRegions: dataRegions ?? this.dataRegions,
      token: token ?? this.token,
      loginResponseEntity: loginResponseEntity ?? this.loginResponseEntity,
      loginModesEntity: loginModesEntity ?? this.loginModesEntity,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
    );
  }

  @override
  String toString() {
    return 'LoginEntity(emailId: $emailId, password: $password, office365AccessToken : $office365AccessToken, googleAccessToken: $googleAccessToken, selectedRegion: $selectedRegion, isFirsttimeLogin: $isFirstTimeLogin, dataRegions: $dataRegions, loginResponseEntity: $loginResponseEntity, tokenEntity: $token)';
  }

  Map<String, dynamic> toJson() {
    return {
      'emailId': emailId,
      'password': password,
      'office365AccessToken': office365AccessToken,
      'googleAccessToken': googleAccessToken,
      'isFirstTimeLogin': isFirstTimeLogin,
      'selectedRegion': selectedRegion,
      'loginModes': loginModesEntity,
      'loginResponseEntity': loginResponseEntity,
      'dataRegions': dataRegions?.map((e) => e.toJson()).toList(),
      'token': token?.toJson()
    };
  }

  factory LoginEntity.fromJson(Map<String, dynamic> json) {
    return LoginEntity(
      emailId: json['emailId'],
      password: json['passsword'],
      office365AccessToken: json['office365AccessToken'],
      googleAccessToken: json['googleAccesstoken'],
      isFirstTimeLogin: json['isFirstTimeLogin'],
      selectedRegion: json['selectedRegion'],
      loginModesEntity: json['loginModes'],
      loginResponseEntity: json['loginResponse'],
      dataRegions: json['dataRegions']
          ?.map((e) => DataRegionEntity.fromJson(e))
          .toList(),
      token: TokenEntity.fromJson(json['token']),
    );
  }
}
