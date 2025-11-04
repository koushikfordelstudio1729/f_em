// {
//     "OverrideFirstSignatory": false,
//     "listAttachmentDetails": [],
//     "MergeDocumentDetails": [],
//     "DynamicSignatoryConfig": [],
//     "ExceptionUserDetails": [],
//     "GeoTagging": "12P1B, Singahalli, Bangalore Division, Karnataka, India#13.1655978#77.7078779",
//     "HSMCertificatePin": "",
//     "HSMCertificateId": -1,
//     "IsPeruriSign": false,
//     "LinkedWorkflowId": 0,
//     "Location": "12P1B, Singahalli, Bangalore Division, Karnataka, India",
//     "Reason": "Signing",
//     "Signatories": [
//         {
//             "MailSendingOptions": 1,
//             "SubscriberId": 125,
//             "SignatureImage": ""
//         },
//         {
//             "MailSendingOptions": 1,
//             "SubscriberId": 137,
//             "SignatureImage": ""
//         }
//     ],
//     "SignerAttachmentDetails": [],
//     "TemplateId": 85,
//     "WorkflowType": 1,
//     "Initials": "",
//     "StampDetails": {
//         "StampImage": "",
//         "StampName": ""
//     },
//     "DocumentIds": [
//         114586
//     ]
// }

import 'package:em_signer_flutter/commons/components/envelope/data/models/document_upload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/optional_settings_dto.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/signatory.dart';

class InitiateFormTemplateDto {
  final bool overrideFirstSignatory;
  final List<DocumentUploadDto> listAttachmentDetails;
  final int? esignVersion;
  final String? initials;
  final StampDetails? stampDetails;
  // final List<ControlInfoDTO>? controlInfo;
  final List<int>? documentIds; // New optional field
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

  InitiateFormTemplateDto({
    this.esignVersion,
    required this.overrideFirstSignatory,
    required this.listAttachmentDetails,
    this.mergeDocumentDetails = const [],
    this.optionalSettings,
    this.initials,
    this.stampDetails,
    this.documentIds, // Added to constructor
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
  });

  factory InitiateFormTemplateDto.fromDetails({
    required String location,
    required String geoTagging,
    required int templateId,
    required List<Signatory> signatories,
    final String? initials,
    final StampDetails? stampDetails,
    required List<int> documentIds, // Added to factory constructor
    int? hsmCertificateId,
    String? hsmCertificatePin,
    OptionalSettingsDto? optionalSettings,
    int? esignVersion,
    List<DocumentUploadDto>? attachments,
    required String reason,
  }) {
    return InitiateFormTemplateDto(
      overrideFirstSignatory: false,
      listAttachmentDetails: attachments ?? [],
      mergeDocumentDetails: [],
      initials: initials,
      documentIds: documentIds,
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
      workflowType: 1,
      optionalSettings: optionalSettings,
      esignVersion: esignVersion,
      stampDetails: stampDetails,
    );
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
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
    };

    if (initials != null) {
      data['Initials'] = initials;
    }

    if (stampDetails != null) {
      data['StampDetails'] = stampDetails!.toJson();
    }

    if (documentIds != null) {
      data['DocumentIds'] = documentIds;
    }
    if (optionalSettings != null) {
      data['OptionalSettings'] = optionalSettings!.toJson();
    }

    if (esignVersion != null) {
      data['EsignVersion'] = esignVersion;
    }

    return data;
  }
}

//     "StampDetails": {
//         "StampImage": "",
//         "StampName": ""
//     },

class StampDetails {
  final String stampImage;
  final String stampName;

  StampDetails({
    this.stampImage = '',
    this.stampName = '',
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    data['StampImage'] = stampImage;
    data['StampName'] = stampName;
    return data;
  }
}
