

import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/download_workflow_documents_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class DownloadWorkflowDocumentsUsecase {
  
 final OtherActionsRepository _repository;

  DownloadWorkflowDocumentsUsecase(this._repository);

  Future<List<DownloadWorkflowDocumentsEntity>> call(int workFlowId) async
  {
    return await _repository.downloadWorkflowDocuments(workFlowId);
  }
  
}