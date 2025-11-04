import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signatories_entity.dart';

import '../../domain/entities/signing_order_entities/initiator_entity.dart';

class SigningOrderPageState {

final bool isLoading;
final String? workflowType;
final List<SignatoriesEntity>? listOfSignatorires;
final List<SignatoriesEntity>? recalledSignatories;
final List<SignatoriesEntity>? otherSignatories;
final InitiatorEntity? initiatorDetailsEntity;

SigningOrderPageState({
   this.isLoading = true, 
   this.workflowType,
  this.listOfSignatorires,
  this.recalledSignatories,
  this.otherSignatories,
  this.initiatorDetailsEntity,
  
   });

  SigningOrderPageState copyWith(
    {
       bool? isLoading,
     String? workflowType,
     List<SignatoriesEntity>? listOfSignatorires,
     List<SignatoriesEntity>? recalledSignatories,
     List<SignatoriesEntity>? otherSignatories,
     InitiatorEntity? initiatorDetailsEntity,

    }
  )
  {
    return SigningOrderPageState(
      isLoading: isLoading??this.isLoading,
      workflowType: workflowType??this.workflowType,
      listOfSignatorires: listOfSignatorires??[],
      recalledSignatories: recalledSignatories??[],
      otherSignatories: otherSignatories??[],
      initiatorDetailsEntity: initiatorDetailsEntity ??  this.initiatorDetailsEntity,
      
    );

  }

  






}