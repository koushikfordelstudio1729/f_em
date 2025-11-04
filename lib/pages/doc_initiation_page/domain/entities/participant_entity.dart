import 'dart:ui';

import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/constants/placeholder_colors.dart';
import 'package:em_signer_flutter/commons/domain/entities/data_region_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/geofencing_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/token_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/user_subscription_entity.dart';
import 'package:em_signer_flutter/pages/profile_page/domain/entities/profile_details_entity.dart';

class ParticipantEntity extends UserEntity {
  final ParticipantRole? role;
  final bool isExternal;
  final String? partyConstitution;
  final String? relationOfParty;
  final String? mobile;
  final String? docType;
  final String? panNumber;
  final String? dateOfBirth;
  final Color backgroundColor;
  final Color borderColor;
  final WorkflowType signingFlowType;
  final String? emailIdPreference;
  final String? modeOfSignature;

  const ParticipantEntity({
    super.name = null,
    super.email = null,
    super.password = null,
    super.userImage,
    super.isFirstTimeLogin = null,
    super.dataRegions,
    super.subscription,
    super.profileDetailsEntity,
    super.isBiometricEnable = false,
    super.permissionId,
    super.isHsmEnabled = false,
    super.isAzureKeyVaultEnabled = false,
    super.token,
    super.geofencingDetails,
    this.role,
    this.isExternal = false,
    super.subscriberId,
    this.partyConstitution,
    this.mobile,
    this.docType,
    this.panNumber,
    this.dateOfBirth,
    this.backgroundColor = PlaceholderColors.purple100,
    this.borderColor = PlaceholderColors.purple600,
    this.emailIdPreference,
    super.isAdmin,
    super.parentId,
    super.isCreateEnvelope,
    this.signingFlowType = WorkflowType.series,
    this.relationOfParty,
    super.isPINRequired,
    super.iseSignaturePINSet,
    super.isLocationEnabled,
    super.akvCertificateCount,
    super.autoSaveInterval,
    super.initials,
    super.isAKVEnrolled,
    super.planName,
    this.modeOfSignature,
  });

  @override
  ParticipantEntity copyWith({
    String? name,
    String? email,
    String? password,
    String? userImage,
    bool? isFirstTimeLogin,
    List<DataRegionEntity>? dataRegions,
    UserSubscriptionEntity? subscription,
    TokenEntity? token,
    List<GeofencingEntity>? geofencingDetails,
    ParticipantRole? role,
    ProfileDetailsEntity? profileDetailsEntity,
    bool? isExternal,
    int? subscriberId,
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
    bool? isCreateEnvelope,
    bool? isAdmin,
    int? parentId,
    WorkflowType? signingFlowType,
    String? relationOfParty,
    bool? isPINRequired,
    bool? iseSignaturePINSet,
    String? companyName,
    String? identificationNumber,
    bool? isLocationEnabled,
    bool? isAKVEnrolled,
    String? planName,
    int? akvCertificateCount,
    int? autoSaveInterval,
    String? initials,
    String? modeOfSignature,
    int? envelopeConsumed,
    int? noofEnvelopes,
  }) {
    return ParticipantEntity(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      userImage: userImage ?? this.userImage,
      isFirstTimeLogin: isFirstTimeLogin ?? this.isFirstTimeLogin,
      dataRegions: dataRegions ?? this.dataRegions,
      subscription: subscription ?? this.subscription,
      token: token ?? this.token,
      geofencingDetails: geofencingDetails ?? this.geofencingDetails,
      role: role ?? this.role,
      isExternal: isExternal ?? this.isExternal,
      subscriberId: subscriberId ?? this.subscriberId,
      partyConstitution: partyConstitution ?? this.partyConstitution,
      mobile: mobile ?? this.mobile,
      docType: docType ?? this.docType,
      panNumber: panNumber ?? this.panNumber,
      dateOfBirth: dateOfBirth ?? this.dateOfBirth,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      emailIdPreference: emailIdPreference ?? this.emailIdPreference,
      permissionId: permissionId ?? this.permissionId,
      isHsmEnabled: isHsmEnabled ?? this.isHsmEnabled,
      isAzureKeyVaultEnabled:
          isAzureKeyVaultEnabled ?? this.isAzureKeyVaultEnabled,
      isBiometricEnable: isBiometricEnable ?? this.isBiometricEnable,
      isAdmin: isAdmin ?? this.isAdmin,
      isCreateEnvelope: isCreateEnvelope ?? this.isCreateEnvelope,
      parentId: parentId ?? this.parentId,
      signingFlowType: signingFlowType ?? this.signingFlowType,
      relationOfParty: relationOfParty ?? this.relationOfParty,
      modeOfSignature: modeOfSignature ?? this.modeOfSignature,
      isPINRequired: isPINRequired ?? this.isPINRequired,
      planName: planName ?? this.planName,
      iseSignaturePINSet: iseSignaturePINSet ?? this.iseSignaturePINSet,
      isLocationEnabled: isLocationEnabled ?? this.isLocationEnabled,
    );
  }

  @override
  String toString() {
    return 'ParticipantEntity( name: $name, email: $email, password: $password, userImage: $userImage, isFirstTimeLogin: $isFirstTimeLogin, dataRegions: $dataRegions, subscription: $subscription, token: $token, geofensingDetails: $geofencingDetails, role: $role, isExternal: $isExternal, subscriberId: $subscriberId, partyConstitution: $partyConstitution, mobile: $mobile, docType: $docType, panNumber: $panNumber, dateOfBirth: $dateOfBirth, backgroundColor: $backgroundColor, borderColor: $borderColor, emailIdPreference: $emailIdPreference, permissionId: $permissionId, isHsmEnabled: $isHsmEnabled, isAzureKeyVaultEnabled: $isAzureKeyVaultEnabled, isBiometricEnable: $isBiometricEnable, ModeOfSignature: $modeOfSignature)';
  }
}
