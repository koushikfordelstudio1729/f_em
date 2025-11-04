class InitiatePayment {
  String plan;
  String? actualCost;
  String? subscription;
  String? countryCode;
  String? emailId;
  String? taxableAmount;
  String? totalAmount;
  String? tdsAmount;
  String requestType;
  String tan_no;
  int noofusers;

  InitiatePayment({required this.plan, required this.actualCost, required this.subscription, required this.countryCode, required this.taxableAmount, required this.totalAmount, required this.emailId, required this.tdsAmount, required this.requestType, required this.tan_no, required this.noofusers});

  Map<String, dynamic> toJson(){
      return{
        'Plan': plan,
        'ActualCost': actualCost,
        'Subscription': subscription,
        'CountryCode': countryCode,
        'EmailId': emailId,
        'TaxableAmount': taxableAmount,
        'TotalAmount': totalAmount,
        'TDSAmount': tdsAmount,
        'RequestType': requestType,
        'TanNo': tan_no,
        'NoofUsers': noofusers,
      };
  }
}