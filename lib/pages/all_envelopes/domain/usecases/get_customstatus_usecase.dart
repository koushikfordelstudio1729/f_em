import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

import '../entities/custom_list_statuses_entity.dart';

class GetCustomstatusUsecase {
  OtherActionsRepository _repository;

  GetCustomstatusUsecase(this._repository);

  Future<CustomListStatusesEntity> call(){
    return _repository.listCustomStatuses();
  }
}