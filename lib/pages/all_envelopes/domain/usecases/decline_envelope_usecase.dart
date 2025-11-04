import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

import '../entities/declined_envelope_entity.dart';

class DeclineEnvelopeUsecase {
  OtherActionsRepository _repository;

  DeclineEnvelopeUsecase(this._repository);
  Future<CommonResponseEntity> call(String workflowId, String comment){
    return _repository.declineEnvelope(workflowId, comment);

  }
}