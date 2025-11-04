import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

import '../entities/attachment_entity.dart';

class GetAllAttachmentsUsecase {

  OtherActionsRepository _repository;

  GetAllAttachmentsUsecase(this._repository);

  Future<AttachmentEntity> call(int workflowId){
    return _repository.getAllAttachments(workflowId);
  }
}