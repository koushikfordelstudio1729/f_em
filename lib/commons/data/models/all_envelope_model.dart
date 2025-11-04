import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';
import 'package:intl/intl.dart';

import '../../utils/utils.dart';

class AllEnvelopeModel {
  final int? workFlowId;
  final String? name;
  final String? uploadTime;
  final String? displayName;
  final int? documentId;
  final int? originatorId;
  final String? lastsignedDate;
  final String? lasteSignedBy;
  final String? declinedDate;
  final String? declinedBy;
  final String? remarks;
  final String? recalledDate;
  final String? recalledBy;
  final String? voidedOn;
  final String? purgedOn;
  final String? status;
  final String? thumbnailBase64;
  final int? noOfAttachment;
  final int? noOfComments;
  final String? inactivedOn;
  final int? noOfDocuments;
  final String? nextSignatoryName;
  final String? nextSignatoryEmail;
  final String? categoryName;
  final String? envelopeNo;
  final String? referenceNo;
  final String? documents;
    final int? templateId;
    final String? initiatedBy;
    final String? actionDate;
    final String? actionBy;

  AllEnvelopeModel({
    required this.voidedOn,
    required this.purgedOn,
    required this.workFlowId,
    required this.name,
    required this.uploadTime,
    required this.displayName,
    required this.originatorId,
    required this.status,
    required this.documentId,
    required this.declinedDate,
    required this.recalledDate,
    required this.thumbnailBase64,
    required this.declinedBy,
    required this.lastsignedDate,
    required this.recalledBy,
    required this.lasteSignedBy,
    required this.remarks,
    required this.noOfComments,
    required this.noOfAttachment,
    required this.inactivedOn,
    required this.noOfDocuments,
    required this.nextSignatoryName,
    required this.nextSignatoryEmail,
    required this.categoryName,
    required this.envelopeNo,
    required this.referenceNo,
    required this.documents,
    required this.templateId,
    required this.initiatedBy,
    required this.actionDate,
    required this.actionBy,
  });

  Map<String, dynamic> toJson() {
    return {
      'workFlowId': workFlowId,
      'InitaitedBy': name,
      'uploadTime': uploadTime,
      'displayName': displayName,
      'originatorId': originatorId,
      'status': status,
      'DocumentId': documentId,
      'noOfAttachment': noOfAttachment,
      'lastSignedOn': lastsignedDate,
      'DeclinedOn': declinedDate,
      'RecalledOn': recalledDate,
      'ThumbnailBase64': thumbnailBase64,
      'NoofComments': noOfComments,
      'NoOfAttachments': noOfAttachment,
      'InactivatedOn': inactivedOn,
      'VoidedOn': voidedOn,
      'PurgedOn': purgedOn,
      'TemplateId': templateId,
      'InitiatedBy': initiatedBy,
      'ActionDate': actionDate,
      'ActionBy': actionBy,
    };
  }

  factory AllEnvelopeModel.fromJson(Map<String, dynamic> json) {
    return AllEnvelopeModel(
      workFlowId: Utils.getValue<int>(json, 'workFlowId'),
      name: Utils.getValue<String>(json, 'Intitator'),
      uploadTime: Utils.getValue<String>(json, 'UploadTime'),
      displayName: Utils.getValue<String>(json, 'DisplayName'),
      originatorId: Utils.getValue<int>(json, 'originatorId'),
      lastsignedDate: Utils.getValue<String>(json, 'LastSignedOn'),
      lasteSignedBy: Utils.getValue<String>(json, 'LastSignedBy'),
      declinedDate: Utils.getValue<String>(json, 'DeclinedOn'),
      declinedBy: Utils.getValue<String>(json, 'DeclinedBy'),
      remarks: Utils.getValue<String>(json, 'Remarks'),
      recalledDate: Utils.getValue<String>(json, 'RecalledOn'),
      recalledBy: Utils.getValue<String>(json, 'RecalledBy'),
      status: Utils.getValue<String>(json, 'status'),
      documentId: Utils.getValue<int>(json, 'DocumentId'),
      thumbnailBase64: Utils.getValue<String>(json, 'ThumbnailBase64'),
      noOfAttachment: Utils.getValue<int>(json, 'NoOfAttachments'),
      noOfComments: Utils.getValue<int>(json, 'NoOfComments'),
      inactivedOn: Utils.getValue<String>(json, 'InactivedOn'),
      voidedOn: Utils.getValue<String>(json, 'VoidedOn'),
      purgedOn: Utils.getValue<String>(json, 'PurgedOn'),
      categoryName: Utils.getValue<String>(json, 'Category'),
      envelopeNo: Utils.getValue<String>(json, 'EnvelopNo'),
      referenceNo: Utils.getValue<String>(json, 'ReferenceNo'),
      noOfDocuments: Utils.getValue<int>(json, 'Noofdocuments'),
      nextSignatoryName: Utils.getValue<String>(json, 'NextSignatoryName'),
      nextSignatoryEmail: Utils.getValue<String>(json, 'NextSignatoryEmail'),
      documents: Utils.getValue<String>(json, 'Documents'),
      templateId: Utils.getValue<int>(json, 'TemplateId'),
      initiatedBy: Utils.getValue<String>(json, 'InitaitedBy'),
      actionBy: Utils.getValue<String>(json, 'ActionBy'),
      actionDate: Utils.getValue<String>(json, 'ActionDate'),
      
    );
  }

  AllEnvelopeDataEntity toEntity() {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm:ss');
    DateTime parsedDate;

    try {
      parsedDate = dateFormat.parse(uploadTime!);
    } catch (e) {
      throw FormatException('Invalid date format: $uploadTime');
    }

    return AllEnvelopeDataEntity(
      workFlowId: workFlowId ?? 0,
      name: name ?? '',
      uploadTime: uploadTime ?? '',
      displayName: displayName ?? '',
      originatorId: originatorId ?? 0,
      lastsignedDate: lastsignedDate ?? '',
      lasteSignedBy: lasteSignedBy ?? '',
      declinedDate: declinedDate ?? '',
      declinedBy: declinedBy ?? '',
      recalledBy: recalledBy ?? '',
      recalledDate: recalledDate ?? '',
      remarks: remarks ?? '',
      status: status ?? '',
      documentId: documentId ?? 0,
      thumbnailBase64: thumbnailBase64 ?? '',
      noOfAttachment: noOfAttachment ?? 0,
      noOfComments: noOfComments ?? 0,
      inactivedOn: inactivedOn ?? '',
      purgedOn: purgedOn ?? '',
      voidedOn: voidedOn ?? '',
      categoryName: categoryName ?? '',
      envelopeNo: envelopeNo ?? '',
      referenceNo: referenceNo ?? '',
      noOfDocuments: noOfDocuments ?? 0,
      nextSignatoryEmail: nextSignatoryEmail ?? '',
      nextSignatoryName: nextSignatoryName ?? '',
      documents: documents ?? '',
      templateId: templateId ?? 0,
      initaitedBy: initiatedBy ?? '',
      actionBy: actionBy ?? '',
      actionDate: actionDate ?? ''
        );
  }
}
