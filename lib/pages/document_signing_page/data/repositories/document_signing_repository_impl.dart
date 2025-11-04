import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/flexi_esign_response_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/datasources/document_signing_datasource.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_sign_dto.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_signature_response.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/signing_control_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/users_for_delegate_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/document_log_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/pdf_file_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_envelope_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DocumentSigningRepositoryImpl extends DocumentSigningRepository {
  final DocumentSigningDatasource _datasource;

  DocumentSigningRepositoryImpl(this._datasource);

  @override
  Future<SigningEnvelopeEntity> getDocumentToSignById(int workflowId) async {
    try {
      SigningEnvelopeEntity signingEnvelopeEntity =
          (await _datasource.getDocumentToSignById(workflowId)).toEntity();

      final documents = await _datasource.downloadWorkflowDocuments(workflowId);
      print('Documents: ${documents}');

      signingEnvelopeEntity = signingEnvelopeEntity.copyWith(
          documents: documents, workflowId: workflowId);

      print("signingEnvelopeEntity: ${signingEnvelopeEntity.documents}");

      return signingEnvelopeEntity;
    } catch (e) {
      throw CustomException(message: e.toString());
    }
  }

  @override
  Future<List<DraggableElementEntity>> getControlsForEnvelopebyId(
    int id, {
    required UserEntity currentUser,
    required WidgetRef ref,
    required List<int> documentIds,
    required BuildContext context,
    required int templateId,
  }) async {
    try {
      List<SigningControlModel> signingControlModels =
          await _datasource.getControlsForEnvelopebyId(id, templateId);
      print(
          'Number of controls before processing:${signingControlModels.length}');

      signingControlModels = signingControlModels
          .where((control) =>
                  control.controlId != 0 &&
                  control.pageNo >= 0 && // Ensure valid page number
                  control.top > control.height && // Ensure valid dimensions
                  control.width > control.left
              // && control.documentName.isNotEmpty // Ensure document name exists
              )
          .toList();

      print(
          'Number of controls after processing:${signingControlModels.length}');

      return signingControlModels
          .map((e) => e.toEntity(
                currentUser: currentUser,
                ref: ref,
                documentIds: documentIds,
                context: context,
              ))
          .toList();
    } catch (e) {
      throw CustomException(message: e.toString());
    }
  }

  @override
  Future<bool> delegateWorkflow(
      int workflowId, String emailId, String name, String reason) async {
    try {
      final isDelegated =
          await _datasource.delegateWorkflow(workflowId, emailId, name, reason);
      return isDelegated;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<bool> shareWorkflow(int workflowId, String email,
      String messageContent, bool isAttached) async {
    try {
      final isShared = await _datasource.shareWorkflow(
          workflowId, email, messageContent, isAttached);
      return isShared;
    } catch (e) {
      throw CustomException(message: e.toString());
    }
  }

  @override
  Future<void> attachDocument(String attachmentName, String base64FileData,
      String parentDocumentID) async {
    try {
      await _datasource.attachDocument(
          attachmentName, base64FileData, parentDocumentID);
    } catch (e) {
      throw CustomException(message: e.toString());
    }
  }

  @override
  Future<bool> declineWorkflow(int workflowId, String remarks) async {
    try {
      final declinedResponse =
          await _datasource.declineWorkflow(workflowId, remarks);
      return declinedResponse;
    } catch (e) {
      throw CustomException(message: e.toString());
    }
  }

  @override
  Future<List<DocumentLogEntity>> getDocLogs(
      String documentId, String year) async {
    try {
      List<DocumentLogEntity> documentLogEntity =
          (await _datasource.getDocLogs(documentId, year))
              .map((e) => e.toEntity())
              .toList();
      return documentLogEntity;
    } catch (e) {
      throw CustomException(message: e.toString());
    }
  }

  @override
  Future<List<PdfFileEntity>> getPdfFiles(int documentId) async {
    try {
      final documents = await _datasource.downloadWorkflowDocuments(documentId);
      if (documents.isEmpty) return [];

      return documents.map((e) => e.toEntity()).toList();
    } catch (e) {
      // Log the error if needed
      print('Error in getPdfFiles: $e');
      return []; // Return empty list instead of throwing
    }
  }

  @override
  Future<ESignatureResponse> finishReview(ESignDto dto) async {
    try {
      return await _datasource.eSignature(dto);
    } catch (e) {
      throw CustomException(message: e.toString());
    }
  }

  @override
  Future<ESignatureResponse> eSignature(ESignDto dto) async {
    try {
      return await _datasource.eSignature(dto);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<List<UsersForDelegateModel>> getUsersForDelegate() {
    return _datasource.getUsersForDelegate();
  }

  @override
  Future<FlexiEsignResponseEntity> initiateEsignMySignatureForV2(
      ESignDto dto) async {
    final updatedDto = dto.copyWith(authModeForEsignV2: 1, esignVersion: 2);
    try {
      return (await _datasource.initiateEsignMySignature(updatedDto))
          .toEntity();
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<FlexiEsignResponseEntity> initiateEsignMySignatureForV3(
      ESignDto dto) async {
    final updatedDto = dto.copyWith(authModeForEsignV2: 1, esignVersion: 3);
    try {
      return (await _datasource.initiateEsignMySignature(updatedDto))
          .toEntity();
    } catch (e) {
      rethrow;
    }
  }
}
