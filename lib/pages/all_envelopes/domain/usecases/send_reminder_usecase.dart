import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class SendReminderUsecase {
  final OtherActionsRepository _repository;
  SendReminderUsecase(this._repository);

  Future<CommonResponseEntity> call(int workFlowId) {
    return _repository.callReminder(workFlowId);
  }
}
