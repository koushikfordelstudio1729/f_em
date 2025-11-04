import 'package:em_signer_flutter/pages/all_envelopes/data/datasources/other_actions_data_source.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/custom_list_statuses_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/delete_attachment_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_ids_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/download_workflow_documents_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_root_details_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/remarks_root_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signing_order_detials_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

import '../../domain/entities/attachment_entity.dart';
import '../../domain/entities/certificate_details_entity.dart';
import '../../domain/entities/common_response_entity.dart';
import '../../domain/entities/envelope_details_entity.dart';
import '../../domain/entities/post_attachment_entity.dart';
import '../../domain/entities/validation_report_response_entity.dart';

class OtherActionsRepositoryImpl extends OtherActionsRepository{
  OtherActionsDataSource _otherActionsRepository;

  OtherActionsRepositoryImpl(this._otherActionsRepository);
  @override
  Future<CommonResponseEntity> recallDocument(int workflowId, String recalledMessage) async {
    final recalledResponse = await _otherActionsRepository.recallDocument(workflowId, recalledMessage);
    return recalledResponse.toEntity();
    
  }

 

  Future<CommonResponseEntity> inactiveEnvelope(int workFlowId, String status, int documentId) async {
    final inactiveResponse = await _otherActionsRepository.inactiveEnvelope(workFlowId, status, documentId);
    return inactiveResponse.toEntity();

  }
  Future<CommonResponseEntity> callReminder(int workFlowId) async {
    final sendReminderResponse = await _otherActionsRepository.sendReminderEnvelope(workFlowId);
    return sendReminderResponse.toEntity();
  }

  
  @override
  Future<CommonResponseEntity> shareEnvelope(int workFlowId, String emailids, String? share_message, bool isAttachmentsincluded) async{
    final shareResponse = await _otherActionsRepository.shareEnvelope(workFlowId, emailids, share_message, isAttachmentsincluded);
    return shareResponse.toEntity();
  }

  @override
  Future<CertificateDetailsEntity> getCertificateDetails(int documentId) async{
    final certificateResponse = await _otherActionsRepository.getCertificateDetails(documentId);
    return certificateResponse.toEntity();
  }

  @override
  Future<AttachmentEntity> getAllAttachments(int workflowId) async{
    final attachmentResponse = await _otherActionsRepository.getAllAttachments(workflowId);
    return attachmentResponse.toEntity();
  }

  @override
  Future<CommonResponseEntity> declineEnvelope(String workFlowId, String comment) async{
    final declinedResponse = await _otherActionsRepository.declineEnvelope(workFlowId, comment);
    return declinedResponse.toEntity();
  }

  @override
  Future<PostAttachmentEntity> postAttachment(String base64data, String fileName, int workflowId) async{
    final postAttachmentResponse = await _otherActionsRepository.postAttachment(base64data, fileName, workflowId);
    return postAttachmentResponse.toEntity();
  }
  @override
  Future<DeleteAttachmentEntity> deleteAttachment(int documentId) async{
    final deleteAttachmentResponse = await _otherActionsRepository.deleteAttachment(documentId);
    return deleteAttachmentResponse.toEntity();
  }

  @override
  Future<RemarksRootEntity> getRemarks(int workFlowId, String status) async{
    final remarksResponse = await _otherActionsRepository.getRemarks(workFlowId, status);
    return remarksResponse.toEntity();
  }

  @override
  Future<CommonResponseEntity> inactiveDocument(int documentId) async{
    final inactiveResponse = await _otherActionsRepository.inactiveDocument(documentId);
    return inactiveResponse.toEntity();
  }
  @override
  Future<ValidationReportResponseEntity> getValidationReport(String documentId) async{
    final validationReponse = await _otherActionsRepository.validationReport(documentId);
    return validationReponse.toEntity();
  }

  Future<DocumentIdsEntity> getDocumentIds(String workFlowId) async{
    final documentIds = await _otherActionsRepository.getDocumentIds(workFlowId);
    return documentIds.toEntity();
  }

  @override
  Future<SigningOrderDetialsEntity> getSigningOrder(int workFlowId) async{
    final signingOrderResponse = await _otherActionsRepository.getSigningOrder(workFlowId);
    return signingOrderResponse.toEntity();
  }
    @override
  Future<List<DownloadWorkflowDocumentsEntity>> downloadWorkflowDocuments(int workFlowId) async {
    final result =await _otherActionsRepository.downloadWorkflowDocuments(workFlowId);
    return result.map((e) => e.toEntity()).toList();
  }

  Future<CommonResponseEntity> deleteEnvelope(int workFlowId) async{
    final deleteEnvelopeResponse = await _otherActionsRepository.deleteEnvelope(workFlowId);
    return deleteEnvelopeResponse.toEntity();
  }

  Future<CustomListStatusesEntity> listCustomStatuses() async{
    final customliststatuses = await _otherActionsRepository.getcustomliststatuses();
    return customliststatuses.toEntity();
  }

  Future<CommonResponseEntity> updatecustomStatus(int workFlowId, int statusId) async{
    final commonResponse = await _otherActionsRepository.updateStatus(workFlowId, statusId);
    return commonResponse.toEntity();
  }

  Future<EnvelopeRootDetailsEntity> getEnvelopeDetails(int workflowId, String status) async{
    final envelopeDetailsResponse = await _otherActionsRepository.getEnvelopeDetails(workflowId, status);
    return envelopeDetailsResponse.toEntity();
  }
 
}