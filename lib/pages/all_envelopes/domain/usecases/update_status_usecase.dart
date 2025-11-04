import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class UpdateStatusUsecase {
  OtherActionsRepository _repository;

  UpdateStatusUsecase(this._repository);

  Future<CommonResponseEntity> call(int workflowId, int statusId){
    return _repository.updatecustomStatus(workflowId, statusId);
  }
}