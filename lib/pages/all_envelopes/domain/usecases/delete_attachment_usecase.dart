import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

import '../entities/delete_attachment_entity.dart';

class DeleteAttachmentUsecase {

  OtherActionsRepository _repository;

  DeleteAttachmentUsecase(this._repository);

  Future<DeleteAttachmentEntity> call(int documentId){
    return _repository.deleteAttachment(documentId);
  }
}