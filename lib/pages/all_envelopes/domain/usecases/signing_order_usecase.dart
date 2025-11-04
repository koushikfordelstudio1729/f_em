import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signing_order_detials_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/other_actions_repository.dart';

class SigningOrderUsecase {
    final OtherActionsRepository _repository;
  SigningOrderUsecase(this._repository);

  Future<SigningOrderDetialsEntity> call(int  workflowId){
    return _repository.getSigningOrder(workflowId);
  }
}