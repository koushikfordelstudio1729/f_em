// {
//     "OverrideFirstSignatory": false,
//     "listAttachmentDetails": [],
//     "MergeDocumentDetails": [],
//     "ControlInfo": [
//         {
//             "ControlList": [
//                 {
//                     "ControlValue": "tdst",
//                     "DataControlId": "Sig11"
//                 },
//                 {
//                     "ControlValue": "dtst",
//                     "DataControlId": "Sig21"
//                 }
//                 // {
//                 //     "ControlValue": "tddy",
//                 //     "DataControlId": "txt41"
//                 // }
//             ],
//             "PfDocumentId": 467294
//         }
//     ],
//     "DynamicSignatoryConfig": [],
//     "ExceptionUserDetails": [],
//     "GeoTagging": "Bangalore Division, India#13.1656402#77.7079418",
//     "HSMCertificatePin": "",
//     "HSMCertificateId": -1,
//     "IsPeruriSign": false,
//     "LinkedWorkflowId": 0,
//     "Location": "Bangalore Division, Singahalli, 562149, India",
//     "Reason": "Signing",
//     "Signatories": [
//          {
//             "MailSendingOptions": 1,
//             "SignatureImage": "",
//             "SubscriberId": 32346
//         },
//         {
//             "MailSendingOptions": 1,
//             "SubscriberId": 32533
//         }
//     ],
//     "SignerAttachmentDetails": [],
//     "TemplateId": 11517,
//     "WorkflowType": 2
// }

import 'package:em_signer_flutter/commons/components/envelope/data/models/document_upload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/optional_settings_dto.dart';
import 'package:em_signer_flutter/commons/data/models/control_info_dto.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/signatory.dart';

class InitiateFlexiformTemplateDto {
  final bool overrideFirstSignatory;
  final List<DocumentUploadDto> listAttachmentDetails;
  final List<ControlInfoDTO>? controlInfo;
  final List<dynamic> dynamicSignatoryConfig;
  final List<dynamic> exceptionUserDetails;
  final String geoTagging;
  final String hsmCertificatePin;
  final int hsmCertificateId;
  final bool isPeruriSign;
  final int linkedWorkflowId;
  final String location;
  final String reason;
  final List<Signatory> signatories;
  final List<dynamic> signerAttachmentDetails;
  final int templateId;
  final int workflowType;
  final OptionalSettingsDto? optionalSettings;
  final List<MergeDocumentDto> mergeDocumentDetails;
  final int? esignVersion;

  InitiateFlexiformTemplateDto({
    required this.overrideFirstSignatory,
    required this.listAttachmentDetails,
    this.mergeDocumentDetails = const [],
    this.controlInfo,
    required this.dynamicSignatoryConfig,
    required this.exceptionUserDetails,
    required this.geoTagging,
    required this.hsmCertificatePin,
    required this.hsmCertificateId,
    required this.isPeruriSign,
    required this.linkedWorkflowId,
    required this.location,
    required this.reason,
    required this.signatories,
    required this.signerAttachmentDetails,
    required this.templateId,
    required this.workflowType,
    this.optionalSettings,
    this.esignVersion,
  });

  factory InitiateFlexiformTemplateDto.fromDetails({
    required String location,
    required String geoTagging,
    required int templateId,
    required List<Signatory> signatories,
    List<ControlInfoDTO>? controlInfo,
    int? hsmCertificateId,
    String? hsmCertificatePin,
    OptionalSettingsDto? optionalSettings,
    int? esignVersion,
    List<DocumentUploadDto>? attachments,
    required String reason,
  }) {
    return InitiateFlexiformTemplateDto(
      overrideFirstSignatory: false,
      listAttachmentDetails: attachments ?? [],
      mergeDocumentDetails: [],
      controlInfo: controlInfo,
      dynamicSignatoryConfig: [],
      exceptionUserDetails: [],
      geoTagging: geoTagging,
      hsmCertificatePin: hsmCertificatePin ?? '',
      hsmCertificateId: hsmCertificateId ?? -1,
      isPeruriSign: false,
      linkedWorkflowId: 0,
      location: location,
      reason: reason,
      signatories: signatories,
      signerAttachmentDetails: [],
      templateId: templateId,
      workflowType: 2,
      optionalSettings: optionalSettings,
      esignVersion: esignVersion,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'OverrideFirstSignatory': overrideFirstSignatory,
      'listAttachmentDetails': listAttachmentDetails,
      'MergeDocumentDetails':
          mergeDocumentDetails.map((e) => e.toJson()).toList(),
      'DynamicSignatoryConfig': dynamicSignatoryConfig,
      'ExceptionUserDetails': exceptionUserDetails,
      'GeoTagging': geoTagging,
      'HSMCertificatePin': hsmCertificatePin,
      'HSMCertificateId': hsmCertificateId,
      'IsPeruriSign': isPeruriSign,
      'LinkedWorkflowId': linkedWorkflowId,
      'Location': location,
      'Reason': reason,
      'Signatories': signatories.map((x) => x.toJson()).toList(),
      'SignerAttachmentDetails': signerAttachmentDetails,
      'TemplateId': templateId,
      'WorkflowType': workflowType,
      if (controlInfo != null)
        'ControlInfo': controlInfo?.map((x) => x.toJson()).toList(),
      if (optionalSettings != null)
        'OptionalSettings': optionalSettings!.toJson(),
      if (esignVersion != null) 'EsignVersion': esignVersion,
    };
  }
}
