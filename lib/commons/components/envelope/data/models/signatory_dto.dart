import 'signatory_control_dto.dart';

class SignatoryDto {
  final List<SignatoryControlDto> coordinates;
  final String emailId;
  final String name;
  final String? signatureImage;
  final String? reviewerComment;
  final int signerType;
  final int? signingFlowType;
  final int subscriberId;
  final String modeOfSignature;

  SignatoryDto({
    required this.coordinates,
    required this.emailId,
    required this.name,
    this.signatureImage,
    required this.signerType,
    this.reviewerComment,
    this.signingFlowType,
    required this.subscriberId,
    required this.modeOfSignature,
  });

  Map<String, dynamic> toJson() {
    return {
      'Coordinates': coordinates.map((control) => control.toJson()).toList(),
      'EmailId': emailId,
      'SignerType': signerType,
      'Name': name,
      'SubscriberId': subscriberId,
      if (signingFlowType != null) 'SigningFlowType': signingFlowType,
      if (reviewerComment != null) 'ReviewerComment': reviewerComment,
      if (signatureImage != null) 'SignatureImage': signatureImage,
     'ModeOfSignature': modeOfSignature,
    };
  }
}
