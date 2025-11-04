import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class MarkAsInactiveEnvelopeUsecase {
  final OtherActionsRepository _repository;

  MarkAsInactiveEnvelopeUsecase(this._repository);
  Future<CommonResponseEntity> call(int workFlowId, String status, int? documentId) {
    return _repository.inactiveEnvelope(workFlowId, status, documentId!);
  }
}
