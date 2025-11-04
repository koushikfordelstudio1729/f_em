import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';

class HsmCertificateModel {
  final int profileId;
  final String profileName;
  final bool password;
  final bool isOrgBased;

  HsmCertificateModel({
    required this.profileId,
    required this.profileName,
    required this.password,
    required this.isOrgBased,
  });

  HsmCertificateModel copyWith({
    int? profileId,
    String? profileName,
    bool? password,
    bool? isOrgBased,
  }) {
    return HsmCertificateModel(
      profileId: profileId ?? this.profileId,
      profileName: profileName ?? this.profileName,
      password: password ?? this.password,
      isOrgBased: isOrgBased ?? this.isOrgBased,
    );
  }

  factory HsmCertificateModel.fromJson(Map<String, dynamic> json) {
    return HsmCertificateModel(
      profileId: json['ProfileId'],
      profileName: json['ProfileName'],
      password: json['Password'],
      isOrgBased: json['IsOrgBased'],
    );
  }

  HsmCertificateEntity toEntity() {
    return HsmCertificateEntity(
      profileId: profileId,
      profileName: profileName,
      password: password,
      isOrgBased: isOrgBased,
    );
  }

  @override
  String toString() {
    return 'HsmCertificateModel(profileId: $profileId, profileName: $profileName, password: $password, isOrgBased: $isOrgBased)';
  }
}
