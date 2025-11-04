import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_ids_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class GetDocumentidsUsecase {
  final OtherActionsRepository _repository;
GetDocumentidsUsecase(this._repository);

  Future<DocumentIdsEntity> call(String workFlowId){
    return _repository.getDocumentIds(workFlowId);
  }
}