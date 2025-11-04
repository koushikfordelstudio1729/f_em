import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class ShareEnevelopeUsecase {

  OtherActionsRepository _repository;
  ShareEnevelopeUsecase(this._repository);
  Future<CommonResponseEntity>  call(int workFlowId, String emailds, String? share_message, bool isAttachmentsincluded){
    return _repository.shareEnvelope(workFlowId, emailds, share_message, isAttachmentsincluded);
  }
}