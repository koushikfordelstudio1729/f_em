import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_control_entity.dart';

class FlexiFormControlDetailsEntity {
  final List<SignatoryEntity> signatoryList;
  final List<SigningControlEntity> pfConfigList;

  const FlexiFormControlDetailsEntity({
    required this.signatoryList,
    required this.pfConfigList,
  });

  copyWith({
    List<SignatoryEntity>? signatoryList,
    List<SigningControlEntity>? pfConfigList,
  }) {
    return FlexiFormControlDetailsEntity(
      signatoryList: signatoryList ?? this.signatoryList,
      pfConfigList: pfConfigList ?? this.pfConfigList,
    );
  }

  @override
  String toString() {
    return 'FlexiFormControlDetailsEntity( signatoryList: $signatoryList, pfConfigList: $pfConfigList)';
  }
}

class SignatoryEntity {
  final String? emailId;
  final int subscriberId;
  final bool addExceptionalUser;
  final String signerType;
  final String? name;

  const SignatoryEntity({
    this.emailId,
    this.subscriberId = 0,
    this.addExceptionalUser = false,
    required this.signerType,
    this.name,
  });

  SignatoryEntity copyWith({
    String? emailId,
    int? subscriberId,
    bool? addExceptionalUser,
    String? signerType,
    String? name,
  }) {
    return SignatoryEntity(
      emailId: emailId ?? this.emailId,
      subscriberId: subscriberId ?? this.subscriberId,
      addExceptionalUser: addExceptionalUser ?? this.addExceptionalUser,
      signerType: signerType ?? this.signerType,
      name: name ?? this.name,
    );
  }

  @override
  String toString() {
    return 'SignatoryEntity(emailId: $emailId, subscriberId: $subscriberId, addExceptionalUser: $addExceptionalUser, signerType: $signerType, name: $name)';
  }
}
