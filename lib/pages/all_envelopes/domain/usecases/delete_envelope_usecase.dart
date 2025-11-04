import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

import '../entities/common_response_entity.dart';

class DeleteEnvelopeUsecase {

  OtherActionsRepository _repository;

  DeleteEnvelopeUsecase(this._repository);

  Future<CommonResponseEntity> call(int workflowId) async{
    return _repository.deleteEnvelope(workflowId);
  }
}