import 'package:em_signer_flutter/pages/document_signing_page/data/models/signing_control_model.dart';
import 'package:em_signer_flutter/pages/template_page/domain/entities/flexi_form_control_details_entity.dart';

class FlexiformControlDetailsModel {
  final List<SigningControlModel> pfConfigList;
  final List<SignatoryModel> signatoryList;

  const FlexiformControlDetailsModel({
    this.pfConfigList = const [],
    this.signatoryList = const [],
  });

  factory FlexiformControlDetailsModel.fromJson(Map<String, dynamic> json) {
    return FlexiformControlDetailsModel(
      pfConfigList: (json['PfConfigList'] as List<dynamic>)
          .map((e) => SigningControlModel.fromJson(e, 0))
          .toList(),
      signatoryList: (json['SignatoryList'] as List<dynamic>)
          .map((e) => SignatoryModel.fromJson(e))
          .toList(),
    );
  }

  FlexiFormControlDetailsEntity toEntity() {
    return FlexiFormControlDetailsEntity(
      pfConfigList:
          pfConfigList.map((control) => control.toControlEntity()).toList(),
      signatoryList: signatoryList.map((e) => e.toEntity()).toList(),
    );
  }
}

class SignatoryModel {
  final String? emailId;
  final int subscriberId;
  final bool addExceptionalUser;
  final String signerType;
  final String? name;

  const SignatoryModel({
    this.emailId,
    this.subscriberId = 0,
    this.addExceptionalUser = false,
    required this.signerType,
    this.name,
  });

  factory SignatoryModel.fromJson(Map<String, dynamic> json) {
    return SignatoryModel(
      emailId: json['EmailId'],
      subscriberId: json['SubscriberId'] ?? 0,
      addExceptionalUser: json['AddExceptionalUser'] ?? false,
      signerType: json['SignerType'] ?? '',
      name: json['Name'],
    );
  }

  SignatoryEntity toEntity() {
    return SignatoryEntity(
      emailId: emailId,
      subscriberId: subscriberId,
      addExceptionalUser: addExceptionalUser,
      signerType: signerType,
      name: name,
    );
  }
}
