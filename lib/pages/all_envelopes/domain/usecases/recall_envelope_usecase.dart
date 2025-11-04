import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class RecallEnvelopeUsecase {

  final OtherActionsRepository _repository;

  RecallEnvelopeUsecase(this._repository);
  
  Future<CommonResponseEntity> call(int workflowId, String recalledMessage){
    return _repository.recallDocument(workflowId, recalledMessage);
  }
}