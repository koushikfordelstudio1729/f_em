import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class DelegateWorkflowUsecase {
  final DocumentSigningRepository _repository;

  DelegateWorkflowUsecase(this._repository);

  Future<bool> call(
      int workflowId, String emailId, String name, String reason) async {
    return await _repository.delegateWorkflow(
        workflowId, emailId, name, reason);
  }
}
