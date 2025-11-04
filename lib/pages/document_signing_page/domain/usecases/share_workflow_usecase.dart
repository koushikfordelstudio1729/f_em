import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class ShareWorkflowUsecase {
  final DocumentSigningRepository _repository;

  ShareWorkflowUsecase(this._repository);

  Future<bool> call(int workflowId, String email, String messageContent,
      bool isAttached) async {
    return await _repository.shareWorkflow(
        workflowId, email, messageContent, isAttached);
  }
}
