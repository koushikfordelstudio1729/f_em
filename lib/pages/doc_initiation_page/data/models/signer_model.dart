import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class SignerModel {
  final int subscriberId;
  final String fullName;
  final String emailId;
  final bool isActive;
  final int userType;

  SignerModel({
    required this.subscriberId,
    required this.fullName,
    required this.emailId,
    required this.isActive,
    required this.userType,
  });

  factory SignerModel.fromJson(Map<String, dynamic> json) {
    return SignerModel(
      subscriberId: json['SubscriberId'],
      fullName: json['FullName'],
      emailId: json['Email_Id'],
      isActive: json['IsActive'],
      userType: json['UserType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'SubscriberId': subscriberId,
      'FullName': fullName,
      'Email_Id': emailId,
      'IsActive': isActive,
      'UserType': userType,
    };
  }

  ParticipantEntity toParticipantEntity() {
    return ParticipantEntity(
      subscriberId: subscriberId,
      name: fullName,
      email: emailId,
      isExternal: userType == 4 ? true : false,
    );
  }

  @override
  String toString() {
    return 'SignerModel{subscriberId: $subscriberId, fullName: $fullName, emailId: $emailId, isActive: $isActive, userType: $userType}';
  }
}
