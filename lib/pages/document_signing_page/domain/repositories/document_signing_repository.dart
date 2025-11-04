import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/flexi_esign_response_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_sign_dto.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_signature_response.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/users_for_delegate_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/document_log_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/pdf_file_entity.dart';
// import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_control_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_envelope_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

abstract class DocumentSigningRepository {
  Future<SigningEnvelopeEntity> getDocumentToSignById(int workflowId);

  Future<List<DraggableElementEntity>> getControlsForEnvelopebyId(
    int id, {
    required UserEntity currentUser,
    required WidgetRef ref,
    required List<int> documentIds,
    required BuildContext context,
    required int templateId,
  });

  Future<List<UsersForDelegateModel>> getUsersForDelegate();

  Future<bool> delegateWorkflow(
      int workflowId, String emailId, String name, String reason);

  Future<bool> shareWorkflow(
      int workflowId, String email, String messageContent, bool isAttached);

  Future<void> attachDocument(
      String attachmentName, String base64FileData, String parentDocumentID);

  Future<bool> declineWorkflow(int workflowId, String remarks);

  Future<List<DocumentLogEntity>> getDocLogs(String documentId,String year);

  Future<List<PdfFileEntity>> getPdfFiles(int documentId);

  Future<ESignatureResponse> finishReview(ESignDto dto);

  Future<ESignatureResponse> eSignature(ESignDto dto);

  Future<FlexiEsignResponseEntity> initiateEsignMySignatureForV2(ESignDto dto);

  Future<FlexiEsignResponseEntity> initiateEsignMySignatureForV3(ESignDto dto);
}
