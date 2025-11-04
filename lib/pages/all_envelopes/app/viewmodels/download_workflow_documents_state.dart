import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/download_workflow_documents_entity.dart';

class DownloadWorkflowDocumentsState {
  final bool isLoading;
  final String? base64Data;
  final bool? isResponeRecieved;
  final String? filePath;
  final String? documentName;
  final int? documentId;
  final List<DownloadWorkflowDocumentsEntity>? workflowDocuments;
  

  DownloadWorkflowDocumentsState(
  { 
  this.isLoading = false,
  this.base64Data='',
  this.isResponeRecieved = false,
  this.filePath ='',
  this.documentName ='',
  this.documentId = 0,
  this.workflowDocuments
  });

  DownloadWorkflowDocumentsState copyWith({
   bool? isLoading,
  String? base64Data,
  bool? isResponeRecieved,
  String? filePath,
  String? documentName,
  int? documentId,
  List<DownloadWorkflowDocumentsEntity>? workflowDocuments,

  })
  {
    return DownloadWorkflowDocumentsState(
      isLoading: isLoading ?? this.isLoading,
      base64Data: base64Data ?? this.base64Data,
      isResponeRecieved: isResponeRecieved??this.isResponeRecieved,
      filePath: filePath??this.filePath,
      documentName:documentName??this.documentName,
      documentId: documentId??this.documentId,
      workflowDocuments: workflowDocuments??this.workflowDocuments
    );
  }

  

}