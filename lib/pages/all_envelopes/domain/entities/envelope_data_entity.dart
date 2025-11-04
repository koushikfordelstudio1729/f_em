import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';

class EnvelopeDataEntity {
    final int? totalRecords;
  final int? workFlowId;
  final String? name;
  final String? uploadTime;
  final String? signedDate;
  final String? originatorId;
  final int? workflowtype;
  final int? noOfAttachment;
  final String? comments;
  final int? lotId;
  final int? menuId;
  final int? pfOrder;
  final String? status;
  final bool? addExceptionalUser;
  final int? delegatedto;
  final String? delegatedBy;
  final int? noOfDocsCount;
  final bool? isSigner;
  final String? declinedDate;
  final String? declinedBy;
  final String? inactivedBy;
  final String? remarks;
  final String? recalledDate;
  final String? thumbnailBase64;
  final String? recalledBy;
  final String? voidedOn;
  final String? purgedOn;
  final int? noOfComments;
  final String? inactivedOn;
  final int? noOfDocuments;
  final String? nextSignatoryName;
  final String? nextSignatoryEmail;
  final String? categoryName;
  final String? envelopeNo;
  final String? referenceNo;
  final String? documents;
  final String? displayName;
  final int? documentId;
  final String? lastsignedDate;
  final String? lasteSignedBy;
  final int? templateId;
  final String? initiatedBy;
  final String? actionDate;
  final String? actionBy;
  

  EnvelopeDataEntity({
    this.totalRecords,
    this.declinedBy,
    this.recalledBy,
    this.lasteSignedBy,
    this.displayName,
    this.workFlowId,
    this.uploadTime,
    this.signedDate,
    this.workflowtype,
    this.noOfAttachment,
    this.comments,
    this.lotId,
    this.pfOrder,
    this.originatorId,
    this.menuId,
    this.delegatedBy,
    this.addExceptionalUser,
    this.delegatedto,
    this.noOfDocsCount,
    this.isSigner,
    this.declinedDate,
    this.recalledDate,
    this.name,
    this.status,
    this.thumbnailBase64,
    this.inactivedBy,
    this.remarks,
    this.voidedOn,
    this.purgedOn,
    this.noOfComments,
    this.inactivedOn,
    this.noOfDocuments,
    this.nextSignatoryName,
    this.nextSignatoryEmail,
    this.categoryName,
    this.envelopeNo,
    this.referenceNo,
    this.documents,
    this.documentId,
    this.lastsignedDate,
    this.templateId,
    this.initiatedBy,
    this.actionDate,
    this.actionBy,
  });

  EnvelopeDataEntity copyWith({
      int? totalRecords,
    int? workFlowId,
    String? name,
    String? uploadTime,
    String? signedDate,
    String? originatorId,
    int? workflowtype,
    int? noOfAttachment,
    String? comments,
    int? lotId,
    int? menuId,
    int? pfOrder,
    String? status,
    bool? addExceptionalUser,
    int? delegatedto,
    String? delegatedBy,
    int? noOfDocsCount,
    bool? isSigner,
    String? declinedDate,
    String? declinedBy,
    String? inactivedBy,
    String? remarks,
    String? recalledDate,
    String? thumbnailBase64,
    String? recalledBy,
    String? voidedOn,
    String? purgedOn,
    int? noOfComments,
    String? inactivedOn,
    int? noOfDocuments,
    String? nextSignatoryName,
    String? nextSignatoryEmail,
    String? categoryName,
    String? envelopeNo,
    String? referenceNo,
    String? documents,
    String? displayName,
    int? documentId,
    String? lastsignedDate,
    String? lasteSignedBy,
    int? templateId,
    String? initiatedBy,
    String? actionDate,
    String? actionBy,
  }) {
    return EnvelopeDataEntity(
      totalRecords: totalRecords ?? this.totalRecords,
      displayName: displayName ?? this.displayName,
      workFlowId: workFlowId ?? workFlowId,
      uploadTime: uploadTime ?? uploadTime,
      signedDate: signedDate ?? this.signedDate,
      workflowtype: workflowtype ?? this.workflowtype,
      noOfAttachment: noOfAttachment ?? this.noOfAttachment,
      comments: comments ?? this.comments,
      lotId: lotId ?? this.lotId,
      pfOrder: pfOrder ?? this.pfOrder,
      originatorId: originatorId,
      menuId: menuId,
      delegatedBy: delegatedBy ?? this.delegatedBy,
      addExceptionalUser: addExceptionalUser,
      delegatedto: delegatedto ?? this.delegatedto,
      noOfDocsCount: noOfDocsCount,
      isSigner: isSigner,
      declinedDate: declinedDate ?? this.declinedDate,
      name: name ?? this.name,
      status: status ?? this.status,
      recalledDate: recalledDate ?? this.recalledDate,
      thumbnailBase64: thumbnailBase64 ?? this.thumbnailBase64,
      recalledBy: recalledBy ?? this.recalledBy,
      voidedOn: voidedOn ?? this.voidedOn,
      purgedOn: purgedOn ?? this.purgedOn,
      noOfComments: noOfComments ?? this.noOfComments,
      inactivedOn: inactivedOn ?? this.inactivedOn,
      noOfDocuments: noOfDocuments ?? this.noOfDocuments,
      nextSignatoryName: nextSignatoryName ?? this.nextSignatoryName,
      nextSignatoryEmail: nextSignatoryEmail ?? this.nextSignatoryEmail,
      categoryName: categoryName ?? this.categoryName,
      envelopeNo: envelopeNo ?? this.envelopeNo,
      referenceNo: referenceNo ?? this.referenceNo,
      documents: documents ?? this.documents,
      documentId: documentId ?? this.documentId,
      lastsignedDate: lastsignedDate ?? this.lastsignedDate,
      lasteSignedBy: lasteSignedBy ?? this.lasteSignedBy,
      declinedBy: declinedBy ?? this.declinedBy,
      inactivedBy: inactivedBy ?? this.inactivedBy,
      remarks: remarks ?? this.remarks,
      templateId: templateId ?? this.templateId,
      initiatedBy: initiatedBy ?? this.initiatedBy,
      actionDate: actionDate ?? this.actionDate,
      actionBy: actionBy ?? this.actionBy,
    );
  }

  AllEnvelopeDataEntity toAllEnvelope() {
    return AllEnvelopeDataEntity(
        workFlowId: workFlowId,
        name: name,
        displayName: displayName,
        uploadTime: uploadTime,
        documentId: documentId,
        originatorId: int.parse(originatorId ?? ''),
        lastsignedDate: lastsignedDate,
        lasteSignedBy: lasteSignedBy,
        declinedBy: declinedBy,
        declinedDate: declinedDate,
        recalledDate: recalledDate,
        recalledBy: recalledBy,
        remarks: remarks,
        voidedOn: voidedOn,
        purgedOn: purgedOn,
        status: status,
        thumbnailBase64: thumbnailBase64,
        noOfAttachment: noOfAttachment,
        noOfComments: noOfComments,
        inactivedOn: inactivedOn,
        noOfDocuments: noOfDocuments,
        nextSignatoryName: nextSignatoryName,
        nextSignatoryEmail: nextSignatoryEmail,
        categoryName: categoryName,
        envelopeNo: envelopeNo,
        referenceNo: referenceNo,
        documents: documents,
        templateId: templateId,
        initaitedBy: initiatedBy,
        actionBy: actionBy,
        actionDate: actionDate
        );
  }
}
