import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

import '../entities/envelope_root_details_entity.dart';

class GetEnvelopeDetailsUsecase {
   final OtherActionsRepository _repository;

  GetEnvelopeDetailsUsecase(this._repository);

  Future<EnvelopeRootDetailsEntity> call(int workFlowId, String status){
    return _repository.getEnvelopeDetails(workFlowId, status);
  }
}