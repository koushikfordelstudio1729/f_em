import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class MarkAsInactiveDocumentUsecase {
  final OtherActionsRepository _repository;
  MarkAsInactiveDocumentUsecase(this._repository);
  Future<CommonResponseEntity> call( int documentID){
    return _repository.inactiveDocument( documentID);
  }
}