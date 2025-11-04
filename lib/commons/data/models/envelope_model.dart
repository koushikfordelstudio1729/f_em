library;

import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:intl/intl.dart';
import 'package:em_signer_flutter/commons/domain/entities/envelope_entity.dart';
import 'package:em_signer_flutter/commons/domain/entities/em_document_entity.dart';

class EnvelopeModel {
  final int? totalRecords;
  final int? workFlowId;
  final String? name;
  final String? uploadTime;
  final String? displayName;
  final int? workflowType;
  final int? documentId;
  final int? originatorId;
  final String? lastsignedDate;
  final String? lasteSignedBy;
  final String? declinedDate;
  final String? declinedBy;
  final String? remarks;
  final String? recalledDate;
  final String? thumbnailBase64;
  final String? recalledBy;
  final String? voidedOn;
  final String? purgedOn;
  final String? status;
  final int? noOfAttachment;
  final int? noOfComments;
  final String? inactivedOn;
  final int? noOfDocuments;
  final String? nextSignatoryName;
  final String? nextSignatoryEmail;
  final String? envelopeNo;
  final String? categoryName;
  final String? referenceNo;
  final String? documents;
  final String? documentNumber;
  final int? signatureType;
  final String? department;
  final String? comments;
  final int? lotId;
  final int? menuId;
  final int? pfOrder;
  final bool? addExceptionalUser;
  final int? delegatedto;
  final String? delegatedBy;
  final int? noOfDocsCount;
  final bool? isSigner;
  final int? templateId;
  final String? initaitedBy;


  EnvelopeModel({
    this.totalRecords,
    this.voidedOn,
    this.purgedOn,
    this.workFlowId,
    this.name,
    this.uploadTime,
    this.displayName,
    this.originatorId,
    this.status,
    this.documentId,
    this.declinedDate,
    this.recalledDate,
    this.lastsignedDate,
    this.lasteSignedBy,
    this.remarks,
    this.noOfComments,
    this.noOfAttachment,
    this.inactivedOn,
    this.noOfDocuments,
    this.nextSignatoryEmail,
    this.nextSignatoryName,
    this.referenceNo,
    this.thumbnailBase64,
    this.envelopeNo,
    this.categoryName,
    this.documents,
    this.declinedBy,
    this.recalledBy,
    this.workflowType,
    this.documentNumber,
    this.signatureType,
    this.department,
    this.comments,
    this.lotId,
    this.menuId,
    this.pfOrder,
    this.addExceptionalUser,
    this.delegatedto,
    this.delegatedBy,
    this.noOfDocsCount,
    this.isSigner,
    this.templateId,
    this.initaitedBy,
  });

  // Convert the Model to a Map (for local storage or POST requests)
  Map<String, dynamic> toJson() {
    return {
      'totalRecords': totalRecords,
      'workFlowId': workFlowId,
      'InitaitedBy': name,
      'uploadTime': uploadTime,
      'displayName': displayName,
      'originatorId': originatorId,
      'status': status,
      'DocumentId': documentId,
      'noOfAttachment': noOfAttachment,
      'signatureType': signatureType,
      'department': department,
      'comments': comments,
      'lotId': lotId,
      'menuId': menuId,
      'pfOrder': pfOrder,
      'addExceptionalUser': addExceptionalUser,
      'delegatedto': delegatedto,
      'delegatedBy': delegatedBy,
      'noOfDocsCount': noOfDocsCount,
      'isSigner': isSigner,
      'declinedDate': declinedDate,
      'recalledDate': recalledDate,
      'thumbnailBase64': thumbnailBase64,
      'TemplateId': templateId,
      'InitiatedBy': initaitedBy,
    };
  }

  // Convert the response JSON to a EnvelopeModel
  factory EnvelopeModel.fromJson(Map<String, dynamic> json) {
    return EnvelopeModel(
      totalRecords: Utils.getValue<int>(json, 'totalRecords'),
      workFlowId: Utils.getValue<int>(json, 'WorkFlowId'),
      name: Utils.getValue<String>(json, 'name'),

      uploadTime: Utils.getValue<String>(json, 'uploadTime'),
      displayName: Utils.getValue<String>(json, 'displayName'),
      originatorId: Utils.getValue<int>(json, 'originatorId'),
      categoryName: Utils.getValue<String>(json, 'Category'),
      documentNumber: Utils.getValue<String>(json, 'documentNumber'),
      referenceNo: Utils.getValue<String>(json, 'referenceNo'),
      status: Utils.getValue<String>(json, 'Status'),
      documentId: Utils.getValue<int>(json, 'documentId'),
      workflowType: Utils.getValue<int>(json, 'workflowType'),
      noOfAttachment: Utils.getValue<int>(json, 'NoofAttachments'),
      signatureType: Utils.getValue<int>(json, 'signatureType'),
      department: Utils.getValue<String>(json, 'department'),
      comments: Utils.getValue<String>(json, 'comments'),
      lotId: Utils.getValue<int>(json, 'lotId'),
      menuId:
          Utils.getValue<int>(json, 'menuId'), // Note: Changed from 'MenuID'
      pfOrder: Utils.getValue<int>(json, 'pfOrder'),
      addExceptionalUser: Utils.getValue<bool>(json, 'addExceptionalUser'),
      delegatedto: Utils.getValue<int>(json, 'delegatedto'),
      delegatedBy: Utils.getValue<String>(json, 'delegatedBy'),
      noOfDocsCount: Utils.getValue<int>(json, 'noOfDocsCount'),
      isSigner: Utils.getValue<bool>(json, 'isSigner'),
      declinedDate: Utils.getValue<String>(json, 'DeclinedOn'),
      recalledDate: Utils.getValue<String>(json, 'RecalledOn'),
      thumbnailBase64: Utils.getValue<String>(json, 'ThumbnailBase64'),
      lastsignedDate: Utils.getValue<String>(json, 'LastSignedOn'),
      lasteSignedBy: Utils.getValue<String>(json, 'LastSignedBy'),
      declinedBy: Utils.getValue<String>(json, 'DeclinedBy'),
      remarks: Utils.getValue<String>(json, 'Remarks'),
      recalledBy: Utils.getValue<String>(json, 'RecalledBy'),
      envelopeNo: Utils.getValue<String>(json, 'EnvelopNo'),
      nextSignatoryName: Utils.getValue<String>(json, 'NextSignatoryName'),
      nextSignatoryEmail: Utils.getValue<String>(json, 'NextSignatoryEmail'),
      noOfComments: Utils.getValue<int>(json, 'NoOfComments'),
      inactivedOn: Utils.getValue<String>(json, 'InactivedOn'),
      voidedOn: Utils.getValue<String>(json, 'VoidedOn'),
      purgedOn: Utils.getValue<String>(json, 'PurgedOn'),
      documents: Utils.getValue<String>(json, 'Documents'),
      noOfDocuments: Utils.getValue<int>(json, 'Noofdocuments'),
      templateId: Utils.getValue<int>(json, 'TemplateId'),
      initaitedBy: Utils.getValue<String>(json, 'InitaitedBy'),
    );
  }

  // Convert EnvelopeModel to EnvelopeEntity for business logic use
  EnvelopeEntity toEntity() {
    final dateFormat = DateFormat('dd/MM/yyyy HH:mm:ss');
    DateTime parsedDate;

    try {
      parsedDate = dateFormat.parse(uploadTime ?? '');
    } catch (e) {
      throw FormatException('Invalid date format: $uploadTime');
    }

    return EnvelopeEntity(
      id: workFlowId.toString(),
      name: name,
      referenceNumber: referenceNo,
      status: status,
      documents: [
        EMDocumentEntity(
          documentId: documentId.toString(),
          title: displayName ?? '',
          status: status ?? '',
          createdDate: parsedDate,
          fileData: '', // Placeholder for file data
        )
      ],
    );
  }

  EnvelopeDataEntity toEnvelopeDataEntity() {
    return EnvelopeDataEntity(
      workFlowId: workFlowId ?? 0,
      name: name ?? '',
      uploadTime: uploadTime ?? '',
      displayName: displayName ?? '',
      originatorId: originatorId.toString(),
      lastsignedDate: lastsignedDate ?? 'N/A',
      lasteSignedBy: lasteSignedBy ?? 'N/A',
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
      noOfDocuments: noOfDocuments ?? 0,
      envelopeNo: envelopeNo ?? '',
      referenceNo: referenceNo ?? '',
      documents: documents ?? '',
      nextSignatoryName: nextSignatoryName ?? '',
      nextSignatoryEmail: nextSignatoryEmail ?? '',
      categoryName: categoryName ?? '',
      totalRecords: totalRecords,
      workflowtype: workflowType,
      comments: comments,
      lotId: lotId,
      pfOrder: pfOrder,
      menuId: menuId,
      delegatedBy: delegatedBy,
      addExceptionalUser: addExceptionalUser,
      delegatedto: delegatedto,
      noOfDocsCount: noOfDocsCount,
      isSigner: isSigner,
      initiatedBy: initaitedBy,
      templateId: templateId
    );
  }
}
