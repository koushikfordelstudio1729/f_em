import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/certificate_details_entity.dart';

class CertificateDetailsModel {
   bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  String? response;

  CertificateDetailsModel({this.isSuccess, this.messages, this.errorCode, this.response});

  CertificateDetailsModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    messages = json['Messages'];
    errorCode = json['ErrorCode'];
    response = json['Response'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['Messages'] = this.messages;
    data['ErrorCode'] = this.errorCode;
    data['Response'] = this.response;
    return data;
  }

      CertificateDetailsEntity toEntity(){
        return CertificateDetailsEntity(
          isSuccess: isSuccess, 
          messages: messages, 
          errorCode: errorCode, 
          response: response);
      }

}