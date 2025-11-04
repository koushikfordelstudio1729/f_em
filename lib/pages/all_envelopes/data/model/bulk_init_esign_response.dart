import '../../domain/entities/bulk_eign_my_signature_entity.dart';

class BulkInitEsignResponse {
  final bool isSuccess;
  final List<String>? messages;
  final int? errorcode;
  final TransactionDetails? response;

  BulkInitEsignResponse({required this.isSuccess, this.messages, this.errorcode,  this.response});

  factory BulkInitEsignResponse.fromJson(Map<String, dynamic> json){

    return BulkInitEsignResponse(
    isSuccess:  json['IsSuccess'] ?? false,
    messages: json['Messages'] != null ? (json['Messages'] as List).cast<String>() : [],
    errorcode: json['ErrorCode'],
    response : json['Response'] != null ? TransactionDetails.fromJson(json['Response']): null
    );
}
  Map<String, dynamic> toJson(){
    return {
    'IsSuccess' : isSuccess,
    'Messages':  messages,
    'ErrorCode' : errorcode,
    'Response': response?.toJson()
    };
  }
  BulkeSignMySignatureResponseEntity toEntity(){
    return BulkeSignMySignatureResponseEntity(
      isSuccess: isSuccess,
      messages: messages,
      errorCode: errorcode ?? 0,
      response: response?.toEntity(),
    );
  }

}

class TransactionDetails{
  final String transactionNumber;
  final String responseCode;
  final String? documentIds;
  final String redirectURL;

  TransactionDetails({required this.transactionNumber, required this.responseCode, this.documentIds, required this.redirectURL});

  factory TransactionDetails.fromJson(Map<String, dynamic> json){
    return TransactionDetails(
      transactionNumber: json['TransactionNumber'] ?? '', 
      responseCode: json['ResponseCode'] ?? '', 
      documentIds: json['DocumentIds'],
      redirectURL: json['RedirectURL']
    );
  }
  Map<String, dynamic> toJson(){
    
    return {
      'TransactionNumber': transactionNumber,
      'ResponseCode': responseCode,
      'DocumentIds': documentIds,
      'RedirectURL': redirectURL,
    };
  }

TransactionDetailsEntity toEntity(){
  return TransactionDetailsEntity(transactionNumber: transactionNumber, responseCode: responseCode, documentIds: documentIds, redirectURL: redirectURL);
}


}