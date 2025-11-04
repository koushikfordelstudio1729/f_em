import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';

class AllEnvelopeDataEntity {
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
  final String? initaitedBy;
  final String? actionDate;
  final String? actionBy;

  AllEnvelopeDataEntity({
    required this.workFlowId,
    required this.name,
    required this.uploadTime,
    required this.displayName,
    required this.documentId,
    required this.originatorId,
    required this.lastsignedDate,
    required this.lasteSignedBy,
    required this.declinedBy,
    required this.declinedDate,
    required this.recalledBy,
    required this.recalledDate,
    required this.remarks,
    required this.voidedOn,
    required this.purgedOn,
    required this.inactivedOn,
    required this.noOfAttachment,
    required this.noOfComments,
    required this.thumbnailBase64,
    required this.status,
    required this.categoryName,
    required this.documents,
    required this.envelopeNo,
    required this.nextSignatoryEmail,
    required this.nextSignatoryName,
    required this.noOfDocuments,
    required this.referenceNo,
    required this.templateId,
    required this.initaitedBy,
    required this.actionDate,
    required this.actionBy,
  });

  AllEnvelopeDataEntity copyWith({
    final int? workFlowId,
    final String? name,
    final String? uploadTime,
    final String? displayName,
    final int? documentId,
    final int? originatorId,
    final String? lastsignedDate,
    final String? lasteSignedBy,
    final String? declinedDate,
    final String? declinedBy,
    final String? remarks,
    final String? recalledDate,
    final String? recalledBy,
    final String? voidedOn,
    final String? purgedOn,
    final String? status,
    final String? thumbnailBase64,
    final int? noOfAttachment,
    final int? noOfComments,
    final String? inactivedOn,
    final int? noOfDocuments,
    final String? nextSignatoryName,
    final String? nextSignatoryEmail,
    final String? categoryName,
    final String? envelopeNo,
    final String? referenceNo,
    final String? documents,
    final int? templateId,
    final String? initaitedBy,
    final String? actionDate,
    final String? actionBy,
  }) {
    return AllEnvelopeDataEntity(
      workFlowId: workFlowId,
      name: name,
      displayName: displayName,
      uploadTime: uploadTime,
      documentId: documentId,
      originatorId: originatorId,
      lasteSignedBy: lasteSignedBy,
      lastsignedDate: lastsignedDate,
      declinedBy: declinedBy,
      declinedDate: declinedDate,
      recalledBy: recalledBy,
      recalledDate: recalledDate,
      remarks: remarks,
      status: status,
      inactivedOn: inactivedOn,
      voidedOn: voidedOn,
      purgedOn: purgedOn,
      thumbnailBase64: thumbnailBase64,
      noOfAttachment: noOfAttachment,
      noOfComments: noOfComments,
      noOfDocuments: noOfDocuments,
      nextSignatoryName: nextSignatoryName,
      nextSignatoryEmail: nextSignatoryEmail,
      categoryName: categoryName,
      envelopeNo: envelopeNo,
      referenceNo: referenceNo,
      documents: documents,
      templateId: templateId,
      initaitedBy: initaitedBy,
      actionBy: actionBy,
      actionDate: actionDate
    );
  }

  EnvelopeDataEntity toEnvelopeDataEntity() {
    return EnvelopeDataEntity(
      totalRecords: 0,
      workFlowId: workFlowId,
      name: name,
      uploadTime: uploadTime,
      noOfAttachment: noOfAttachment,
      comments: '',
      lotId: 0,
      menuId: 0,
      pfOrder: 0,
      originatorId: originatorId.toString(),
      status: status,
      delegatedBy: '',
      delegatedto: 0,
      documentId: documentId,
      lastsignedDate: lastsignedDate,
      lasteSignedBy: lasteSignedBy,
      declinedDate: declinedDate,
      declinedBy: declinedBy,
      remarks: remarks,
      recalledDate: recalledDate,
      thumbnailBase64: thumbnailBase64,
      recalledBy: recalledBy,
      voidedOn: voidedOn,
      purgedOn: purgedOn,
      noOfComments: noOfComments,
      inactivedOn: inactivedOn,
      noOfDocuments: noOfDocuments,
      nextSignatoryName: nextSignatoryName,
      nextSignatoryEmail: nextSignatoryEmail,
      categoryName: categoryName,
      envelopeNo: envelopeNo,
      referenceNo: referenceNo,
      documents: documents,
      addExceptionalUser: false,
      displayName: displayName,
      isSigner: false,
      initiatedBy: initaitedBy,
      noOfDocsCount: noOfDocuments,
      actionBy: actionBy,
      actionDate: actionDate,
    );
  }
}
