
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/remarks_root_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class GetRemarksSummaryUsecase {
  final OtherActionsRepository _repository;
  GetRemarksSummaryUsecase(this._repository);
  Future<RemarksRootEntity> call(int workFlowId, String status){
    return _repository.getRemarks(workFlowId, status);
  }

}