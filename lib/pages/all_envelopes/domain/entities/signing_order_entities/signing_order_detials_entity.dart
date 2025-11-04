import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/initiator_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signatories_entity.dart';

class SigningOrderDetialsEntity {

  final String? workFlowType;
  final List<SignatoriesEntity>? signatories_entity;
  final InitiatorEntity? initiatorEntity;

  SigningOrderDetialsEntity(this.workFlowType, this.signatories_entity, this.initiatorEntity);

}