// {
//     "AuthModeForESignV2": 0,
//     "DocumentID": 465997,
//     "DocumentName": "new-test70.pdf",
//     "DonotSendCompletionMailToParticipants": false,
//     "EsignVersion": 0,
//     "FileData": "",
//     "GeoTagging": "Bangalore Division, India#13.165636#77.7079437",
//     "HSMCertificateId": -1,
//     "HSMCertificatePin": "",
//     "IsPeruriSign": false,
//     "listAttachmentDetails": [],
//     "Location": "Bangalore Division, Singahalli, 562149, India",
//     "QRCodeCordinats": [],
//     "Reason": "Signing",
//     "ReferenceNo": "",
//     "CollectPaymentFromParticipant":true,
//     "Amount":100,
//     "Signatories": [
//       {
//         "Coordinates": [
//           {
//             "ControlType": 5,
//             "ControlValue": "fggg",
//             "DataControlId": "Name01",
//             "FontColor": "Black",
//             "FontSize": 10,
//             "FontType": "Arial",
//             "Height": 402,
//             "IncludeInQRCode": 0,
//             "IsBold": 0,
//             "IsItalic": 0,
//             "IsMandatory": 0,
//             "Left": 142,
//             "Mandatory": 0,
//             "MaxLength": 0,
//             "MultiLine": 0,
//             "PageNumber": "1",
//             "Placeholder": "Name",
//             "TextAlign": "Left",
//             "Top": 372,
//             "Width": 312,
//             "screenWidth": 375,
//             "screenHeight": 812
//           },
//           {
//             "ControlType": 4,
//             "FontSize": 0,
//             "Height": 660,
//             "IncludeInQRCode": 0,
//             "IsBold": 0,
//             "IsItalic": 0,
//             "IsMandatory": 0,
//             "Left": 291,
//             "Mandatory": 0,
//             "MaxLength": 0,
//             "MultiLine": 0,
//             "PageNumber": "1",
//             "Top": 720,
//             "Width": 411,
//             "screenWidth": 375,
//             "screenHeight": 812
//           }
//         ],
//         "EmailId": "ofctest@yopmail.com",
//         "SignatureImage": "",
//         "SignerType": 1
//       }
//     ],
//     "SigningType": 1,
//     "TemplateId": 0,
//     "WorkflowType": 2
//   }

import 'package:em_signer_flutter/commons/components/add_signature/app/provider/add_signature_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/document_upload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/estamp_details_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/estamp_payload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/loan_details_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/loan_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/optional_settings_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/participant_entity_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/qr_code_coordinate_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/signatory_control_dto.dart';
import 'package:em_signer_flutter/commons/components/pdf_viewer/app/providers/pdf_viewer_provider.dart';
import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/envelope_entity.dart';
import 'package:em_signer_flutter/commons/utils/position_utils.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'signatory_dto.dart';

class InitiateEnvelopeDto {
  final int? authModeForEsignV2;
  final int documentId;
  final String documentName;
  final bool doNotSendCompletionMailToParticipants;
  final int esignVersion;
  final String fileData;
  final String? geoTagging;
  final int hsmCertificateId;
  final String hsmCertificatePin;
  final bool isPeruriSign;
  final List<DocumentUploadDto> listAttachmentDetails;
  final String? location;
  final List<QRCodeCoordinateDto> qrCodeCoordinates;
  final String reason;
  final String referenceNo;
  final List<SignatoryDto> signatories;
  final int signingType;
  final int templateId;
  final int workflowType;
  final bool saveToDrafts;
  final OptionalSettingsDto? optionalSettings;
  final List<MergeDocumentDto>? mergeDocumentDetails;
  final String? eStampType;
  final EStampPayloadDTO? eStampPayload;
  final String? eSignaturePin;
  final bool? collectPaymentFromParticipant;
  final int? amount;

  InitiateEnvelopeDto({
    this.authModeForEsignV2,
    required this.documentId,
    required this.documentName,
    required this.doNotSendCompletionMailToParticipants,
    required this.esignVersion,
    required this.fileData,
    required this.geoTagging,
    required this.hsmCertificateId,
    required this.hsmCertificatePin,
    required this.isPeruriSign,
    required this.listAttachmentDetails,
    this.location,
    required this.qrCodeCoordinates,
    required this.reason,
    required this.referenceNo,
    required this.signatories,
    required this.signingType,
    required this.templateId,
    required this.workflowType,
    this.saveToDrafts = false,
    this.optionalSettings,
    this.mergeDocumentDetails,
    this.eStampType,
    this.eStampPayload,
    this.eSignaturePin,
    this.collectPaymentFromParticipant,
    this.amount,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'DocumentID': documentId,
      'DocumentName': Utils.sanitizeFileName(documentName),
      'DonotSendCompletionMailToParticipants':
          doNotSendCompletionMailToParticipants,
      'EsignVersion': esignVersion,
      'FileData': fileData,
      'HSMCertificateId': hsmCertificateId,
      'HSMCertificatePin': hsmCertificatePin,
      'IsPeruriSign': isPeruriSign,
      'listAttachmentDetails': listAttachmentDetails,
      'QRCodeCordinats': qrCodeCoordinates.map((qr) => qr.toJson()).toList(),
      'Reason': reason,
      'ReferenceNo': referenceNo,
      'Signatories':
          signatories.map((signatory) => signatory.toJson()).toList(),
      'SigningType': signingType,
      'TemplateId': templateId,
      'WorkflowType': workflowType,
      "SaveToDrafts": saveToDrafts,
      "EStampType": eStampType,
      "EStampPayload": eStampPayload
    };

    if (location != null) {
      data['Location'] = location;
    }

    if (authModeForEsignV2 != null) {
      data['AuthModeForESignV2'] = authModeForEsignV2;
    }

    if (geoTagging != null) {
      data['GeoTagging'] = geoTagging;
    }

    if (optionalSettings != null) {
      data['OptionalSettings'] = optionalSettings!.toJson();
    }

    if (mergeDocumentDetails != null && mergeDocumentDetails!.isNotEmpty) {
      data['MergeDocumentDetails'] =
          mergeDocumentDetails!.map((e) => e.toJson()).toList();
    }
    if (eStampType != null) data['EStampType'] = eStampType!;
    if (eStampPayload != null) data['EStampPayload'] = eStampPayload!.toJson();
    if (eSignaturePin != null) data['eSignaturePin'] = eSignaturePin!;

    if (collectPaymentFromParticipant != null) {
      data['CollectPaymentFromParticipant'] = collectPaymentFromParticipant!;
    }
    if (amount != null) data['Amount'] = amount!;

    return data;
  }

  InitiateEnvelopeDto copyWith({
    int? authModeForEsignV2,
    int? documentId,
    String? documentName,
    bool? doNotSendCompletionMailToParticipants,
    int? esignVersion,
    String? fileData,
    String? geoTagging,
    int? hsmCertificateId,
    String? hsmCertificatePin,
    bool? isPeruriSign,
    List<DocumentUploadDto>? listAttachmentDetails,
    String? location,
    List<QRCodeCoordinateDto>? qrCodeCoordinates,
    String? reason,
    String? referenceNo,
    List<SignatoryDto>? signatories,
    int? signingType,
    int? templateId,
    int? workflowType,
    bool? saveToDrafts,
    OptionalSettingsDto? optionalSettings,
    List<MergeDocumentDto>? mergeDocumentDetails,
    String? eStampType,
    EStampPayloadDTO? eStampPayload,
    String? eSignaturePin,
    bool? collectPaymentFromParticipant,
    int? amount,
  }) {
    return InitiateEnvelopeDto(
      authModeForEsignV2: authModeForEsignV2 ?? this.authModeForEsignV2,
      documentId: documentId ?? this.documentId,
      documentName: documentName ?? this.documentName,
      doNotSendCompletionMailToParticipants:
          doNotSendCompletionMailToParticipants ??
              this.doNotSendCompletionMailToParticipants,
      esignVersion: esignVersion ?? this.esignVersion,
      fileData: fileData ?? this.fileData,
      geoTagging: geoTagging ?? this.geoTagging,
      hsmCertificateId: hsmCertificateId ?? this.hsmCertificateId,
      hsmCertificatePin: hsmCertificatePin ?? this.hsmCertificatePin,
      isPeruriSign: isPeruriSign ?? this.isPeruriSign,
      listAttachmentDetails:
          listAttachmentDetails ?? this.listAttachmentDetails,
      location: location ?? this.location,
      qrCodeCoordinates: qrCodeCoordinates ?? this.qrCodeCoordinates,
      reason: reason ?? this.reason,
      referenceNo: referenceNo ?? this.referenceNo,
      signatories: signatories ?? this.signatories,
      signingType: signingType ?? this.signingType,
      templateId: templateId ?? this.templateId,
      workflowType: workflowType ?? this.workflowType,
      saveToDrafts: saveToDrafts ?? this.saveToDrafts,
      optionalSettings: optionalSettings ?? this.optionalSettings,
      mergeDocumentDetails: mergeDocumentDetails ?? this.mergeDocumentDetails,
      eStampType: eStampType ?? this.eStampType,
      eStampPayload: eStampPayload ?? this.eStampPayload,
      eSignaturePin: eSignaturePin ?? this.eSignaturePin,
      collectPaymentFromParticipant:
          collectPaymentFromParticipant ?? this.collectPaymentFromParticipant,
      amount: amount ?? this.amount,
    );
  }

  factory InitiateEnvelopeDto.fromEnvelope(
    EnvelopeEntity envelope,
    int documentIndex, {
    List<DraggableElementEntity>? draggableElements,
    int? templateId,
    required String location,
    String? geoTaggingLocation,
    String? signatureImage,
    bool? saveToDrafts,
    required WidgetRef ref,
    bool isDraft = false,
  }) {
    print('Inside DTO fromEnvelope for document index: $documentIndex');

    final pdfViewerState = ref.watch(pdfViewerProvider);
    final currentUser = ref.watch(authProvider).user;
    final signatureState = ref.watch(signatureProvider);
    final globalEnvelopeState = ref.watch(globalEnvelopeProvider);
    final previewPageState = ref.watch(documentPreviewPageProvider);

    final hsmCertificateId = currentUser!.isHsmEnabled!
        ? signatureState.selectedHsmCertificateId ?? -1
        : -1;
    final hsmCertificatePin = currentUser.isHsmEnabled!
        ? signatureState.selectedHsmCertificatePin ?? ''
        : '';

    final containerWidth = pdfViewerState.containerWidth;

    final qrElements = draggableElements
        ?.where((element) =>
            (element.type == PlaceholderType.qrCode) &&
            element.documentIndex == documentIndex)
        .toList();

    // Convert QR elements to QRCodeCoordinates
    final qrCodeCoordinates = qrElements?.map((element) {
          final apiResult = PositionUtils.uiToApiCoordinates(
            uiCoordinates: UiCoordinates(
              position: element.position,
              size: element.size,
            ),
            pdfPages: pdfViewerState.pdfPages,
            containerWidth: containerWidth,
          );

          return QRCodeCoordinateDto(
            left: apiResult.left,
            top: apiResult.top,
            width: apiResult.width,
            height: apiResult.height,
            pageNumber: (apiResult.pageIndex + 1).toString(),
            selectedPage: "CURRENT",
          );
        }).toList() ??
        [];

    final nonQrElements = draggableElements
        ?.where((element) => element.type != PlaceholderType.qrCode)
        .toList();

    String? getPlaceholderData(DraggableElementEntity element) {
      if (element.type.value != 5) return null;

      switch (element.type) {
        case PlaceholderType.name:
          return 'Name';
        case PlaceholderType.designation:
          return 'Designation';
        case PlaceholderType.department:
          return 'Department';
        case PlaceholderType.mobile:
          return 'Mobile Number';
        case PlaceholderType.email:
          return 'Email ID';
        case PlaceholderType.idNumber:
          return 'Identification No';
        default:
          return null;
      }
    }

    List<ParticipantEntity> reorderParticipants(
      List<ParticipantEntity> participants,
      String currentUserEmail,
    ) {
      // If there are no participants or only one participant, return as is
      if (participants.isEmpty || participants.length == 1) {
        return participants;
      }

      // Create a new list to store the reordered participants
      List<ParticipantEntity> reorderedList = [];

      // First, let's group participants into series and parallel sections
      List<List<ParticipantEntity>> sections = [];
      List<ParticipantEntity> currentSection = [];

      for (var participant in participants) {
        if (currentSection.isEmpty) {
          currentSection.add(participant);
        } else if (participant.signingFlowType ==
            currentSection.first.signingFlowType) {
          currentSection.add(participant);
        } else {
          sections.add(List.from(currentSection));
          currentSection = [participant];
        }
      }
      if (currentSection.isNotEmpty) {
        sections.add(currentSection);
      }

      // Now process each section
      for (var section in sections) {
        if (section.first.signingFlowType == WorkflowType.parallel) {
          // For parallel sections, find if current user is in this section
          int currentUserIndex =
              section.indexWhere((p) => p.email == currentUserEmail);

          if (currentUserIndex != -1) {
            // Move current user to the front of the parallel section
            var currentUser = section[currentUserIndex];
            section.removeAt(currentUserIndex);
            section.insert(0, currentUser);
          }
        }
        reorderedList.addAll(section);
      }

      return reorderedList;
    }

    final reorderedParticipants = reorderParticipants(
      envelope.participants ?? [],
      currentUser.email!,
    );

    List<SignatoryDto> signatories = reorderedParticipants.isNotEmpty
        ? reorderedParticipants.map(
            (participant) {
              // Filter draggable elements for this participant and document
              final participantElements = nonQrElements
                      ?.where((element) =>
                          element.participant!.email == participant.email)
                      .toList() ??
                  [];

              print('Participant Elements: $participantElements');

              List<SignatoryControlDto> controls = [];

              for (var element in participantElements) {
                final apiResult = PositionUtils.uiToApiCoordinates(
                  uiCoordinates: UiCoordinates(
                    position: element.position,
                    size: element.size,
                  ),
                  pdfPages: pdfViewerState.pdfPages,
                  containerWidth: containerWidth,
                );

                // Only include controls that belong to the current document
                if (apiResult.documentIndex == documentIndex) {
                  String controlValue = '';

                  // Determine control value based on type
                  switch (element.type) {
                    case PlaceholderType.name:
                      controlValue = element.data ?? currentUser.name ?? '';
                      break;
                    case PlaceholderType.email:
                      controlValue = element.data ?? currentUser.email ?? '';
                      break;
                    case PlaceholderType.designation:
                      controlValue = element.data ??
                          currentUser.profileDetailsEntity?.designation ??
                          '';
                      break;
                    case PlaceholderType.department:
                      controlValue = element.data ??
                          currentUser.profileDetailsEntity?.department ??
                          '';
                      break;
                    case PlaceholderType.checkbox:
                    case PlaceholderType.radio:
                      controlValue = element.isChecked ?? false ? 'true' : '';
                      break;
                    case PlaceholderType.initials:
                      controlValue = signatureState.userInitials ?? '';
                      break;
                    default:
                      controlValue = element.data ?? '';
                  }

                  controls.add(SignatoryControlDto(
                      controlType: element.type.value,
                      controlValue: currentUser.email == participant.email
                          ? controlValue
                          : '',
                      dataControlId: element.id,
                      fontSize: element.fontSize ?? 10,
                      height: apiResult.height,
                      includeInQRCode: 0,
                      isBold: element.isBold ?? false ? 1 : 0,
                      isItalic: element.isItalic ?? false ? 1 : 0,
                      isMandatory: (element.isMandetory ?? false) ? 1 : 0,
                      left: apiResult.left,
                      mandatory: (element.isMandetory ?? false) ? 1 : 0,
                      maxLength: element.maxLength ?? 0,
                      multiLine: element.isMultiline ?? false ? 1 : 0,
                      pageNumber: (apiResult.pageIndex + 1).toString(),
                      placeholder: getPlaceholderData(element),
                      textAlign: element.alignment?.value ?? 'Left',
                      top: apiResult.top,
                      width: apiResult.width,
                      groupName: element.type == PlaceholderType.radio
                          ? element.groupName
                          : null,
                      signatureVisibility:
                          element.isInvisible ?? false ? 0 : 1));
                }
              }

              print(
                  'Controls for doc $documentIndex and participant ${participant.email}: $controls');

              if (isDraft && controls.isEmpty) {
                controls.add(
                  SignatoryControlDto(
                    controlType: -1,
                    fontSize: 10,
                    height: -1,
                    includeInQRCode: 0,
                    isBold: 0,
                    isItalic: 0,
                    isMandatory: 0,
                    left: -1,
                    mandatory: 0,
                    maxLength: 0,
                    multiLine: 0,
                    pageNumber: '0',
                    top: -1,
                    width: -1,
                  ),
                );
              }

              return SignatoryDto(
                coordinates: controls,
                emailId: participant.email ?? '',
                name: participant.name ?? '',
                subscriberId: participant.subscriberId ?? 0,
                signatureImage: currentUser.email == participant.email
                    ? signatureImage
                    : null,
                reviewerComment: currentUser.email == participant.email
                    ? globalEnvelopeState.reviewerComment
                    : null,
                signerType: participant.role?.value ?? 1,
                modeOfSignature: participant.modeOfSignature ?? '3',
                signingFlowType:
                    participant.signingFlowType == WorkflowType.series
                        ? null
                        : 2,
              );
            },
          ).toList()
        : [];

    List<ParticipantEntityDTO> participants =
        reorderedParticipants.map((participant) {
      return ParticipantEntityDTO(
        fulnm: participant.name ?? '',
        cntrprtycntnm: participant.name ?? '',
        cntrprtyaddr: " ",
        reltocntrct: participant.relationOfParty ?? "",
        emlid: participant.email ?? '',
        cntrprtycntmobno: participant.mobile ?? '',
        panno: participant.panNumber ?? '',
        ovdtype: participant.docType ?? '',
        ovdid: participant.docType ?? '',
        doi: participant.dateOfBirth ?? '',
        lglcnstn: participant.partyConstitution ?? '',
        partytyp: participant.partyConstitution ?? '',
      );
    }).toList();

    List<EStampDetailsDTO> estampingdetails =
        (envelope.documents ?? []).map((doc) {
      return EStampDetailsDTO(
        firstparty: envelope.firstPartyName ?? '',
        secondparty: envelope.secondPartyName ?? '',
        stampDutyAmount: doc.stampDutyAmount ?? '',
        considerationPrice: doc.considerationPrice ?? '',
        descriptionofDocument: envelope.description ?? '',
        stampdutyPaidby: 'ABC',
        articleCode: doc.articleCode ?? '',
      );
    }).toList();

    //TODO complete this two

    final isAccountClosed =
        globalEnvelopeState.loanDetails.accountStatus == 'Open'
            ? 'No'
            : globalEnvelopeState.loanDetails.accountStatus == 'Closed'
                ? 'Yes'
                : '';

    LoanDetailsDTO loandetails = LoanDetailsDTO(
      dtofsnctn:
          (globalEnvelopeState.loanDetails.sanctionDate ?? DateTime.now())
              .toIso8601String()
              .split('T')[0],
      emiamt: globalEnvelopeState.loanDetails.installmentAmount ?? '',
      rtofint: globalEnvelopeState.loanDetails.rateOfInterest ?? '',
      snctnamt: globalEnvelopeState.loanDetails.sanctionAmount ?? '',
      tenure: globalEnvelopeState.loanDetails.loanTenure ?? '',
      ntrofcrdt: envelope.contract.contractValue,
      isacctclosed: isAccountClosed,
      fundtyp: globalEnvelopeState.loanDetails.fundingStatus ?? '',
      currofsanc: 'INR',
      crdtsubtyp: globalEnvelopeState.loanDetails.creditSubType ?? '',
      fcltynm: globalEnvelopeState.loanDetails.facilityNameOfTheLoan ?? '',
    );

    LoanDTO loan = LoanDTO(
      loanno: envelope.contract.contractNumber == "1"
          ? globalEnvelopeState.loanDetails.loanNo
          : null,
      snctnno: envelope.contract.contractNumber == "1"
          ? globalEnvelopeState.loanDetails.sanctionNo
          : null,
      regType: envelope.contract.contractNumber,
      state: envelope.stateName ?? '',
      estampdtls: estampingdetails,
      prtcptentty: participants,
      loandtls: envelope.contract.contractNumber == "1" ? loandetails : null,
    );

    String estampType = previewPageState.estampingEntity.mode.name;

    print('Signatories: $signatories');

    convertReminderStringToInt() {
      switch (envelope.reminder) {
        case 'Don’t remind':
          return 0;
        case 'Every day':
          return 1;
        case 'Every 3 day':
          return 3;
        case 'Every 5 day':
          return 5;
        case 'Every 7 day':
          return 7;
        default:
          return 0;
      }
    }

    bool optionalSettingsAvailable() {
      return (envelope.reminder != null && envelope.reminder!.isNotEmpty) ||
          (envelope.watermark != null && envelope.watermark!.isNotEmpty) ||
          (envelope.additionalMessage != null &&
              envelope.additionalMessage!.isNotEmpty) ||
          (envelope.envelopeExpiry != null &&
              envelope.envelopeExpiry!.isNotEmpty);
    }

    int getWorkflowType() {
      final allInParallel = reorderedParticipants.every((participant) {
        return participant.signingFlowType == WorkflowType.parallel;
      });

      if (allInParallel) {
        return 3;
      }

      return 1;
    }

    final isParticipantInList = reorderedParticipants.isNotEmpty
        ? ((reorderedParticipants.any((participant) {
              return (participant.email == currentUser.email) &&
                  (participant.signingFlowType == WorkflowType.parallel);
            })) ||
            (reorderedParticipants.first.email == currentUser.email &&
                reorderedParticipants.first.signingFlowType ==
                    WorkflowType.series))
        : false;

    final userSignatureState = ref.watch(userSignatureProvider);

    String getSigningReason() {
      switch (userSignatureState.version) {
        case SignatureType.eSignature:
          return (currentUser.isLocationEnabled ?? false)
              ? signatureState.signingReason
              : '';
        case SignatureType.v2:
        case SignatureType.v3:
          return signatureState.signingReason;
      }
    }

    final listAttachmentDetails = envelope.attachments.map((atchmnt) {
      return DocumentUploadDto(
          base64FileData: atchmnt.fileData, documentName: atchmnt.title);
    }).toList();

    final reason = isParticipantInList
        ? previewPageState.draggableElements.any((element) =>
                element.participant!.email == currentUser.email &&
                element.type == PlaceholderType.signature)
            ? getSigningReason()
            : 'Reviewing'
        : 'Initiating';

    final updatedLocation = !(currentUser.isLocationEnabled ?? false) &&
            userSignatureState.version == SignatureType.eSignature
        ? null
        : location;

    return InitiateEnvelopeDto(
      // authModeForEsignV2: 0,
      documentId: envelope.uploadedDocuments[documentIndex].documentId ?? 0,
      documentName: documentIndex == 0
          ? envelope.name ?? ''
          : envelope.uploadedDocuments[documentIndex].documentName ?? '',
      esignVersion: 0,
      fileData: '',
      geoTagging: geoTaggingLocation,
      hsmCertificateId: hsmCertificateId,
      hsmCertificatePin: hsmCertificatePin,
      isPeruriSign: false,
      listAttachmentDetails: listAttachmentDetails,
      location: updatedLocation,
      reason: reason,
      referenceNo: envelope.referenceNumber ?? '',
      signatories: signatories,
      signingType: 1,
      templateId: templateId ?? 0,
      workflowType: getWorkflowType(),
      doNotSendCompletionMailToParticipants: false,
      qrCodeCoordinates: qrCodeCoordinates,
      saveToDrafts: saveToDrafts ?? false,
      optionalSettings: optionalSettingsAvailable()
          ? OptionalSettingsDto(
              envelopeExpirey: envelope.envelopeExpiry?.isNotEmpty == true
                  ? int.tryParse(envelope.envelopeExpiry!) ?? 0
                  : 0,
              reminder: convertReminderStringToInt(),
              waterMark: envelope.watermark ?? '',
              additionalMessage: envelope.additionalMessage ?? '',
            )
          : null,
      mergeDocumentDetails:
          envelope.uploadedDocuments[documentIndex].mergeDocuments,
      eStampType: previewPageState.eStampingEnabled ? estampType : null,
      eStampPayload: previewPageState.eStampingEnabled
          ? EStampPayloadDTO(loan: loan)
          : null,
      eSignaturePin: previewPageState.eSignaturePin,
      collectPaymentFromParticipant:
          previewPageState.estampingEntity.shouldCollectFromParticipant == true
              ? true
              : null,
      amount: int.tryParse(previewPageState.estampingEntity.amount ?? ''),
    );
  }
}
