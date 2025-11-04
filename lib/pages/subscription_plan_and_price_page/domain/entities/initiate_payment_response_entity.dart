class InitiatePaymentResponseEntity {
  final  bool? isSuccess;
  final  List<String>? messages;
  final int? errorCode;
  final InitiatePaymentEntity? paymentEntity;


  InitiatePaymentResponseEntity({required this.isSuccess, required this.messages, required this.errorCode, required this.paymentEntity});


  InitiatePaymentResponseEntity copyWith({
      bool? isSuccess,
      List<String>? messages,
      int? errorCode,
      InitiatePaymentEntity? paymentEntity,
  }){
    return InitiatePaymentResponseEntity(
      isSuccess: isSuccess ?? this.isSuccess, 
      messages: messages ?? this.messages, 
      errorCode: errorCode ?? this.errorCode, 
      paymentEntity: paymentEntity ?? this.paymentEntity,
      );
  }
}

class InitiatePaymentEntity{
  String? countryCode;
  String? emailId;
  String? plan;
  String? subscription;
  double? actualCost;
  String? serviceTax;
  double? totalAmount;
  String? paymentRefCode;

  InitiatePaymentEntity({required this.countryCode, required this.emailId, required this.plan, required this.subscription, required this.actualCost, required this.serviceTax, required this.totalAmount, required this.paymentRefCode});

  InitiatePaymentEntity copyWith({
    String? countryCode,
    String? emailId,
    String? plan,
    String? subscription,
    double? actualCost,
    String? serviceTax,
    double? totalAmount,
    String? paymentRefCode,
  }){
    return InitiatePaymentEntity(
      countryCode: countryCode ?? this.countryCode, 
      emailId: emailId ?? this.emailId, 
      plan: plan ?? this.plan,
      subscription: subscription ?? this.subscription, 
      actualCost: actualCost ?? this.actualCost, 
      serviceTax: serviceTax ?? this.serviceTax, 
      totalAmount: totalAmount ?? this.totalAmount, 
      paymentRefCode: paymentRefCode ?? this.paymentRefCode);
  }

}