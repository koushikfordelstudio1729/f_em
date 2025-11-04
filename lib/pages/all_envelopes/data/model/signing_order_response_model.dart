import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/initiator_model.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/signatrories_model.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signatories_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signing_order_detials_entity.dart';

class SigningOrderResponseModel {

  final bool? isSuccess;
  final List<dynamic>? messages;
  final List<SignatoriesModel> signatoriesList;
  final InitiatorModel initiatorModel;
  final String? workFlowType;


  SigningOrderResponseModel({required this.isSuccess, required this.messages, required this.signatoriesList,required this.workFlowType, required this.initiatorModel});

  //fromJson

  factory SigningOrderResponseModel.fromJson(Map<String ,dynamic> json)
  {


   final documentInfoJson =json['Response']['DocumentInfo'];
   final signatoryList = documentInfoJson[0]['Signatories'] as List;
    String workFlowType = documentInfoJson[0]['WorkflowType'];
    return SigningOrderResponseModel(
    isSuccess: Utils.getValue<bool>(json, 'isSucess'), 
    messages: json['Messages'], 
    workFlowType: workFlowType,
    initiatorModel: InitiatorModel.fromJson(json['Response']['Initiator']),
    signatoriesList: signatoryList.map((e)=>SignatoriesModel.fromJson(e)).toList() );
  }

  SigningOrderDetialsEntity toEntity()
  {
    return SigningOrderDetialsEntity(
      workFlowType, signatoriesList.map((e)=>e.toEntity()).toList(), initiatorModel.toEntity());
  }

}
