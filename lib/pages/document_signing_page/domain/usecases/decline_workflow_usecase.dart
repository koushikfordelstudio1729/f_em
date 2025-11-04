import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class DeclineWorkflowUseCase {
  final DocumentSigningRepository _repository;

  DeclineWorkflowUseCase(this._repository);

  Future<bool> call(int workflowId, String remarks) async {
    return await _repository.declineWorkflow(workflowId, remarks);
  }
}
