import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/custom_list_statuses_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_ids_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/download_workflow_documents_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_root_details_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/remarks_root_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signing_order_detials_entity.dart';

import '../entities/attachment_entity.dart';
import '../entities/certificate_details_entity.dart';
import '../entities/common_response_entity.dart';
import '../entities/declined_envelope_entity.dart';
import '../entities/delete_attachment_entity.dart';
import '../entities/envelope_details_entity.dart';
import '../entities/post_attachment_entity.dart';
import '../entities/validation_report_response_entity.dart';

abstract class OtherActionsRepository {
  Future<CommonResponseEntity> recallDocument(int workflowId, String recalledMessage);
  Future<CommonResponseEntity> inactiveEnvelope(int workflowId, String status, int documentId);
  Future<CommonResponseEntity> callReminder(int workFlowId);
  Future<CommonResponseEntity> inactiveDocument(int documentId);
  Future<RemarksRootEntity> getRemarks(int workFlowId, String status);
  Future<ValidationReportResponseEntity> getValidationReport(String documentId);
  Future<DocumentIdsEntity> getDocumentIds(String workflowId);
  Future<CertificateDetailsEntity> getCertificateDetails(int documentId);
  Future<AttachmentEntity> getAllAttachments(int workflowId);
  Future<DeleteAttachmentEntity> deleteAttachment(int documentId);
  Future<CommonResponseEntity> declineEnvelope(String workFlowId, String comment);
  Future<PostAttachmentEntity> postAttachment(String base64Data, String fileName, int workflowId);
  Future<CommonResponseEntity> shareEnvelope(int workFlowId, String emailids, String? share_message, bool isAttachmentsincluded);
  Future<SigningOrderDetialsEntity> getSigningOrder(int workFlowId);
  Future<List<DownloadWorkflowDocumentsEntity>> downloadWorkflowDocuments(int workFlowId);
  Future<CommonResponseEntity> deleteEnvelope(int workFlowId);
  Future<CustomListStatusesEntity> listCustomStatuses();
  Future<CommonResponseEntity> updatecustomStatus(int workflowId, int statusId);
  Future<EnvelopeRootDetailsEntity> getEnvelopeDetails(int workflowId, String status);
}