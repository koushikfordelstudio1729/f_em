import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signatories_entity.dart';

class SignatoriesModel {
  
    final String? emailId;
    final String? name;
    final String? status;
    final String? remarks;
    final int? signerType;
    final String? signedDate;

  SignatoriesModel({required this.emailId, required this.name, required this.status, required this.remarks, required this.signerType, required this.signedDate});

    


    //fromJson
  factory SignatoriesModel.fromJson(Map<String, dynamic> json)
  {
    return SignatoriesModel(
      emailId: Utils.getValue<String>(json, 'EmailID'),
      name:  Utils.getValue<String>(json, 'Name'),
      status: Utils.getValue<String>(json, 'Status'), 
      remarks: Utils.getValue<String>(json, 'Remarks'),
      signerType:  Utils.getValue<int>(json, 'SignerType'),
      signedDate:  Utils.getValue<String>(json, 'SignedDate'));

  }

    //toEntity
  SignatoriesEntity toEntity()
  {
    return SignatoriesEntity(emailId, name, status, remarks, signerType, signedDate);
  }



  
}