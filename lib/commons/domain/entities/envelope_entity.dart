import 'package:em_signer_flutter/commons/components/envelope/domain/entities/uploaded_document_entity.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/company_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_or_group.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participants_group_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/views/widgets/estamping_details_widgets/estamping_envelope_details_step1_widget.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_entity.dart';

class EnvelopeEntity {
  final String? id;
  final String? name;
  final String? referenceNumber;
  final String? status;
  final DateTime? createdAt;
  final List<EMDocumentEntity>? documents;
  final CompanyEntity? company;
  final List<ParticipantEntity>? participants;
  final List<ParticipantsGroupEntity>? groups;
  final List<ParticipantOrGroup>? participantOrGroups;
  final WorkflowType workflowtype;
  final EStampingEntity? eStampingEntity;

  final ContractType contract;
  final String? firstPartyName;
  final String? secondPartyName;
  final String? stateName;
  final String? description;
  final String? envelopeExpiry;
  final String? watermark;
  final String? reminder;
  final String? language;
  final String? additionalMessage;
  final List<EMDocumentEntity> attachments;
  final List<UploadedDocumentEntity> uploadedDocuments;
  final int? templateId;

  EnvelopeEntity({
    this.id,
    this.status,
    this.documents,
    this.name,
    this.referenceNumber,
    this.createdAt,
    this.company,
    this.participants,
    this.groups,
    this.participantOrGroups,
    this.workflowtype = WorkflowType.series,
    this.eStampingEntity,
    this.envelopeExpiry,
    this.contract =
        const ContractType(contractNumber: "4", contractValue: 'Operational'),
    this.watermark,
    this.firstPartyName,
    this.secondPartyName,
    this.stateName,
    this.description,
    this.reminder,
    this.language,
    this.additionalMessage,
    this.attachments = const [],
    this.uploadedDocuments = const [],
    this.templateId,
  });

  @override
  String toString() {
    return 'EnvelopeEntity(id: $id, name: $name, referenceNumber: $referenceNumber, status: $status, documents: $documents, createdAt: $createdAt,  eStampingEntity: $eStampingEntity, envelopeExpiry: $envelopeExpiry, watermark: $watermark, reminders: $reminder, language: $language,additionalMessage: $additionalMessage, attachments: $attachments,   contract: $contract,firstPartyName: $firstPartyName,secondPartyName:$secondPartyName,stateName: $stateName,description: $description,)';
  }

  EnvelopeEntity copyWith({
    String? id,
    String? name,
    String? referenceNumber,
    String? status,
    List<EMDocumentEntity>? documents,
    DateTime? createdAt,
    CompanyEntity? company,
    List<ParticipantEntity>? participants,
    List<ParticipantsGroupEntity>? groups,
    List<ParticipantOrGroup>? participantOrGroups,
    WorkflowType? workflowtype,
    EStampingEntity? eStampingEntity,
    ContractType? contract,
    String? firstPartyName,
    String? secondPartyName,
    String? stateName,
    String? description,
    String? envelopeExpiry,
    String? watermark,
    String? reminder,
    String? language,
    String? additionalMessage,
    List<EMDocumentEntity>? attachments,
    List<UploadedDocumentEntity>? uploadedDocuments,
    int? templateId,
  }) {
    return EnvelopeEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      referenceNumber: referenceNumber ?? this.referenceNumber,
      status: status ?? this.status,
      documents: documents ?? this.documents,
      createdAt: createdAt ?? this.createdAt,
      company: company ?? this.company,
      participants: participants ?? this.participants,
      groups: groups ?? this.groups,
      participantOrGroups: participantOrGroups ?? this.participantOrGroups,
      workflowtype: workflowtype ?? this.workflowtype,
      eStampingEntity: eStampingEntity ?? this.eStampingEntity,
      contract: contract ?? this.contract,
      firstPartyName: firstPartyName ?? this.firstPartyName,
      secondPartyName: secondPartyName ?? this.secondPartyName,
      stateName: stateName ?? this.stateName,
      description: description ?? this.description,
      envelopeExpiry: envelopeExpiry ?? this.envelopeExpiry,
      watermark: watermark ?? this.watermark,
      reminder: reminder ?? this.reminder,
      language: language ?? this.language,
      additionalMessage: additionalMessage ?? this.additionalMessage,
      attachments: attachments ?? this.attachments,
      uploadedDocuments: uploadedDocuments ?? this.uploadedDocuments,
      templateId: templateId ?? this.templateId,
    );
  }

  // Serialization method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'referenceNumber': referenceNumber,
      'status': status,
      'documents': documents?.map((e) => e.toJson()).toList(),
      'createdAt': createdAt,
      'company': company,
      'participants': participants?.map((e) => e.toJson()).toList(),
      'groups': groups?.map((e) => e.toJson()).toList(),
      // 'workflowtype': workflowtype,
      'eStampingEntity': eStampingEntity,
      'contract': contract,
      'firstPartyName': firstPartyName,
      'secondPartyName': secondPartyName,
      'stateName': stateName,
      'description': description,
      'envelopeExpiry': envelopeExpiry,
      'watermark': watermark,
      'reminder': reminder,
      'language': language,
      'additionalMessage': additionalMessage,
      'attachments': attachments.map((e) => e.toJson()).toList(),
      'uploadedDocuments': uploadedDocuments.map((e) => e.toJson()).toList(),
      'templateId': templateId,
    };
  }

  // // Deserialization method
  // factory EnvelopeEntity.fromJson(Map<String, dynamic> json) {
  //   return EnvelopeEntity(
  //     id: json['id'],
  //     name: json['name'],
  //     referenceNumber: json['referenceNumber'],
  //     status: json['status'],
  //     documents:
  //         json['documents']?.map((e) => EMDocumentEntity.fromJson(e)).toList(),
  //     createdAt: json['createdAt'],
  //     company: json['company'],
  //     participants:
  //         json['participants']?.map((e) => UserEntity.fromJson(e)).toList(),
  //     groups: json['groups']
  //         ?.map((e) => ParticipantsGroupEntity.fromJson(e))
  //         .toList(),
  //     workflowtype: json['workflowtype'],
  //     eStampingEntity: json['eStampingEntity'],
  //     contract: json['contract'],
  //     firstPartyName: json['firstPartyName'],
  //     secondPartyName: json['secondPartyName'],
  //     stateName: json['stateName'],
  //     description: json['description'],
  //     envelopeExpiry: json['envelopeExpiry'],
  //     watermark: json['watermark'],
  //     reminder: json['reminder'],
  //     language: json['language'],
  //     additionalMessage: json['additionalMessage'],
  //     attachments: json['attachments']?.map(
  //       (e) => EMDocumentEntity.fromJson(e),
  //     ),
  //     uploadedDocuments: json['uploadedDocuments']
  //         ?.map((e) => UploadedDocumentEntity.fromJson(e))
  //         .toList(),
  //     templateId: json['TemplateId'],
  //   );
  // }
}
