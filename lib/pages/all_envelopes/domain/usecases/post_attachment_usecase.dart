import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

import '../entities/post_attachment_entity.dart';

class PostAttachmentUsecase {

  OtherActionsRepository _repository;

  PostAttachmentUsecase(this._repository);

  Future<PostAttachmentEntity> call(String base64EncodedString, String fileName, int workflowId){
    return _repository.postAttachment(base64EncodedString, fileName, workflowId);
  }
}