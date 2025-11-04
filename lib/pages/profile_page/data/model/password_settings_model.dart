

import 'package:em_signer_flutter/pages/profile_page/domain/entities/change_password_settings_entity.dart';

class PasswordSettingsModel {

    final int? id;
    final String? loginId;
    final int? passwordAgingDays;
    final int? pwdMinCharacters;
    final int? pwdMaxCharacters;
    final bool? isPwdUppercase;
    final bool? isPwdLowercase;
    final bool? isPwdNumbers;
    final bool? isPwdSpecialCharacters;
    final int? noOfOldPwdChecked;
    final int? noOfIncorrectAttempts;
    final String? pwdcreatedDate;
    final String? pwdLastUpdatedDate;
    final int? pwdExpireDaysLeft;

  PasswordSettingsModel({this.id, this.loginId, this.passwordAgingDays, this.pwdMinCharacters, this.pwdMaxCharacters, this.isPwdUppercase, this.isPwdLowercase, this.isPwdNumbers, this.isPwdSpecialCharacters, this.noOfOldPwdChecked, this.noOfIncorrectAttempts, this.pwdcreatedDate, this.pwdLastUpdatedDate, this.pwdExpireDaysLeft});

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'loginId': loginId,
      'passwordAgingDays': passwordAgingDays,
      'pwdMinCharacters': pwdMinCharacters,
      'pwdMaxCharacters': pwdMaxCharacters,
      'isPwdUppercase': isPwdUppercase,
      'isPwdLowercase': isPwdLowercase,
      'isPwdNumbers': isPwdNumbers,
      'isPwdSpecialCharacters': isPwdSpecialCharacters,
      'noOfOldPwdChecked': noOfOldPwdChecked,
      'noOfIncorrectAttempts': noOfIncorrectAttempts,
      'pwdcreatedDate': pwdcreatedDate,
      'pwdLastUpdatedDate': pwdLastUpdatedDate,
      'pwdExpireDaysLeft': pwdExpireDaysLeft,
    };
  }

  factory PasswordSettingsModel.fromJson(Map<String, dynamic> json)
  {
    return PasswordSettingsModel(
      id : json['Id'] as int?,
      loginId : json['LoginId'] as String?,
      passwordAgingDays : json['PasswordAgingDays'] as int?,
      pwdMinCharacters : json['PwdMinCharacters'] as int?,
      pwdMaxCharacters : json['PwdMaxCharacters'] as int?,
      isPwdUppercase : json['IsPwdUppercase'] as bool?,
      isPwdLowercase : json['isPwdLowercase'] as bool?,
      isPwdNumbers  : json['IsPwdNumbers'] as bool?,
      isPwdSpecialCharacters  : json['IsPwdSpecialCharacters'] as bool?,
      noOfOldPwdChecked : json['NoOfOldPwdChecked'] as int?,
      noOfIncorrectAttempts : json['NoOfIncorrectAttempts'] as int?,
      pwdcreatedDate  : json['PwdcreatedDate'] as String?,
      pwdLastUpdatedDate  : json['PwdLastUpdatedDate'] as String?,
      pwdExpireDaysLeft : json['PwdExpireDaysLeft'] as int?);
  }

  ChangePasswordSettingsEntity toEntity()
  {
    return ChangePasswordSettingsEntity(pwdMinCharacters: pwdMinCharacters, pwdMaxCharacters: pwdMaxCharacters, isPwdUppercase: isPwdUppercase, isPwdLowercase: isPwdLowercase, isPwdNumbers: isPwdNumbers, isPwdSpecialCharacters: isPwdSpecialCharacters);
  }


  
  
}