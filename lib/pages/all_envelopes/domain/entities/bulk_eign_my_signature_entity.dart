class BulkeSignMySignatureResponseEntity{
  bool isSuccess;
  List<String>? messages;
  int errorCode;
  TransactionDetailsEntity? response;

  BulkeSignMySignatureResponseEntity({
    required this.isSuccess,
    this.messages,
    required this.errorCode,
    this.response,
  });
}

class TransactionDetailsEntity{
  String transactionNumber;
  String responseCode;
  String? documentIds;
  String? redirectURL;

  TransactionDetailsEntity({
    required this.transactionNumber,
    required this.responseCode,
    this.documentIds,
    this.redirectURL,
  });
}