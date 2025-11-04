class DeclinedEnvelopeEntity {
  bool? isSuccess;
  List<String>? messages;
  int? errorCode;
  dynamic? response;

  DeclinedEnvelopeEntity({
      required this.isSuccess,
      required this.messages,
      required this.errorCode,
      required this.response
  });
  

}