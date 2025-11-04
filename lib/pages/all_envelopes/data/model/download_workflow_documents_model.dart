import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/download_workflow_documents_entity.dart';


class DownloadWorkflowDocumentsModel {

final String? documentName;
final String? base64FileData;
final String? documentId;
final bool? isAttachment;

  DownloadWorkflowDocumentsModel({required this.documentName, required this.base64FileData, required this.documentId, required this.isAttachment});

  Map<String,dynamic> toJson()
  {
    return {
      'documentName':documentName,
      'base64FileData':base64FileData,
      'documentId':documentId,
      'isAttachment':isAttachment
    };
  }

  factory DownloadWorkflowDocumentsModel.fromJson(Map<String,dynamic> json)
  {
    return DownloadWorkflowDocumentsModel(
      documentName:  Utils.getValue<String>(json, 'documentName'),
      base64FileData:Utils.getValue<String>(json, 'base64FileData'),
      documentId: Utils.getValue<int>(json, 'documentId').toString(),
      isAttachment:Utils.getValue<bool>(json, 'isAttachment'),
      );
  }

  DownloadWorkflowDocumentsEntity toEntity()
  {
    return DownloadWorkflowDocumentsEntity(
      base64Pdf: base64FileData, 
      documentName: documentName, 
      documentId: documentId, 
      isAttachment: isAttachment);

  }



}