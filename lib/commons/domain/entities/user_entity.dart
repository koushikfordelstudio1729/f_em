import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/geofencing_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/token_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_subscription_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';
import 'package:flutter/material.dart';

class UserEntity {
  final int? subscriberId;
  final String? name;
  final String? email;
  final String? password;
  final String? userImage;
  final bool? isCreateEnvelope;
  final bool? isAdmin;
  final int? parentId;
  final bool? isFirstTimeLogin;
  final List<DataRegionEntity>? dataRegions;
  final UserSubscriptionEntity? subscription;
  final TokenEntity? token;
  final ProfileDetailsEntity? profileDetailsEntity;
  final bool? isBiometricEnable;
  final String? permissionId;
  final bool? isHsmEnabled;
  final bool? isAzureKeyVaultEnabled;
  final List<GeofencingEntity> geofencingDetails;
  final bool isPINRequired;
  final bool iseSignaturePINSet;
  final bool? isLocationEnabled;
  final bool isAKVEnrolled;
  final int akvCertificateCount;
  final int autoSaveInterval;
  final String initials;
  final int? envelopeConsumed;
  final int? noofEnvelopes;
  final String? planName;

  const UserEntity({
    this.subscriberId,
    this.name = '',
    this.email = '',
    this.password = '',
    this.userImage,
    this.isFirstTimeLogin = false,
    this.dataRegions,
    this.subscription,
    this.token,
    this.profileDetailsEntity,
    this.isBiometricEnable = false,
    this.permissionId,
    this.isHsmEnabled = false,
    this.isAzureKeyVaultEnabled = false,
    this.geofencingDetails = const [],
    this.isCreateEnvelope = false,
    this.isAdmin = false,
    this.parentId = -1,
    this.isPINRequired = false,
    this.iseSignaturePINSet = false,
    this.isLocationEnabled = false,
    this.isAKVEnrolled = false,
    this.akvCertificateCount = 0,
    this.autoSaveInterval = 0,
    this.initials = '',
    this.envelopeConsumed = 0,
    this.noofEnvelopes = 0,
    this.planName,
  });

  UserEntity copyWith({
    int? subscriberId,
    String? name,
    String? email,
    String? password,
    String? userImage,
    bool? isFirstTimeLogin,
    List<DataRegionEntity>? dataRegions,
    UserSubscriptionEntity? subscription,
    TokenEntity? token,
    ParticipantRole? role,
    ProfileDetailsEntity? profileDetailsEntity,
    bool? isExternal,
    String? partyConstitution,
    String? mobile,
    String? docType,
    String? panNumber,
    String? dateOfBirth,
    Color? backgroundColor,
    Color? borderColor,
    String? emailIdPreference,
    String? permissionId,
    bool? isHsmEnabled,
    bool? isAzureKeyVaultEnabled,
    bool? isBiometricEnable,
    List<GeofencingEntity>? geofencingDetails,
    bool? isCreateEnvelope,
    bool? isAdmin,
    int? parentId,
    bool? isPINRequired,
    bool? iseSignaturePINSet,
    bool? isLocationEnabled,
    bool? isAKVEnrolled,
    int? akvCertificateCount,
    int? autoSaveInterval,
    String? initials,
    int? envelopeConsumed,
    int? noofEnvelopes,
    String? planName,
  }) {
    return UserEntity(
      subscriberId: subscriberId ?? this.subscriberId,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      userImage: userImage ?? this.userImage,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
      dataRegions: dataRegions ?? this.dataRegions,
      subscription: subscription ?? this.subscription,
      token: token ?? this.token,
      profileDetailsEntity: profileDetailsEntity ?? this.profileDetailsEntity,
      isBiometricEnable: isBiometricEnable ?? this.isBiometricEnable,
      permissionId: permissionId ?? this.permissionId,
      isHsmEnabled: isHsmEnabled ?? this.isHsmEnabled,
      isAzureKeyVaultEnabled:
          isAzureKeyVaultEnabled ?? this.isAzureKeyVaultEnabled,
      geofencingDetails: geofencingDetails ?? this.geofencingDetails,
      parentId: parentId ?? this.parentId,
      isCreateEnvelope: isCreateEnvelope ?? this.isCreateEnvelope,
      isAdmin: isAdmin ?? this.isAdmin,
      isPINRequired: isPINRequired ?? this.isPINRequired,
      iseSignaturePINSet: iseSignaturePINSet ?? this.iseSignaturePINSet,
      isLocationEnabled: isLocationEnabled ?? this.isLocationEnabled,
      isAKVEnrolled: isAKVEnrolled ?? this.isAKVEnrolled,
      akvCertificateCount: akvCertificateCount ?? this.akvCertificateCount,
      autoSaveInterval: autoSaveInterval ?? this.autoSaveInterval,
      initials: initials ?? this.initials,
      envelopeConsumed: envelopeConsumed ?? this.envelopeConsumed,
      noofEnvelopes: noofEnvelopes ?? this.noofEnvelopes,
      planName: planName ?? this.planName,
    );
  }

  @override
  String toString() {
    return 'UserEntity(subscriberId: $subscriberId, name: $name, email: $email, password: $password, isFirstTimeLogin: $isFirstTimeLogin, dataRegions: $dataRegions, subscription: $subscription, token: $token,biometricEnabled:$isBiometricEnable, permissionId: $permissionId, geofencingDetails: $geofencingDetails, isAdmin: $isAdmin, parentId: $parentId, isCreateEnvelope: $isCreateEnvelope, isAKVEnrolled: $isAKVEnrolled, akvCertificateCount: $akvCertificateCount, autoSaveInterval: $autoSaveInterval, initials: $initials, envelopeConsumed: $envelopeConsumed, noofEnvelopes: $noofEnvelopes)';
  }

  // Serialization method
  Map<String, dynamic> toJson() {
    return {
      'subscriberId': subscriberId,
      'name': name,
      'email': email,
      'password': password,
      'userImage': userImage,
      'isFirstTimeLogin': isFirstTimeLogin,
      'dataRegions': dataRegions?.map((e) => e.toJson()).toList(),
      'subscription': subscription?.toJson(),
      'token': token?.toJson(),
      'profileDetailsEntity': profileDetailsEntity?.toJson(),
      'isBiometricEnable': isBiometricEnable,
      'permissionId': permissionId,
      'isHSMEnabled': isHsmEnabled,
      'AzureKeyVaultEnabled': isAzureKeyVaultEnabled,
      'geofencingDetails': geofencingDetails,
      'isCreateEnvelope': isCreateEnvelope,
      'parentId': parentId,
      'isAdmin': isAdmin,
      'isLocationEnabled': isLocationEnabled,
      'isAKVEnrolled': isAKVEnrolled,
      'akvCertificateCount': akvCertificateCount,
      'autoSaveInterval': autoSaveInterval,
      'initials': initials,
      'envelopeConsumed': envelopeConsumed,
      'noofEnvelopes': noofEnvelopes,
      'planName': planName,
    };
  }
}
