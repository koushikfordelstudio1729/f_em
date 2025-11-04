import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/initiate_payment_response_entity.dart';

class InitiatePaymentResponse {
  String? countryCode;
  String? emailId;
  String? plan;
  String? subscription;
  double? actualCost;
  String? serviceTax;
  double? totalAmount;
  String? paymentRefCode;


  InitiatePaymentResponse({this.countryCode, this.emailId, this.plan, this.subscription, this.actualCost, this.serviceTax, this.totalAmount, this.paymentRefCode});

  Map<String, dynamic> toJson(){
    return{
      'CountryCode': countryCode,
      'EmailId': emailId,
      'Plan': plan,
      'Subscription': subscription,
      'ActualCost': actualCost,
      'ServiceTax': serviceTax,
      'TotalAmount': totalAmount,
      'PaymentRefCode': paymentRefCode,

    };
  }

    factory InitiatePaymentResponse.fromJson(Map<String, dynamic> json){
      return InitiatePaymentResponse(
        countryCode: json['CountryCode'],
        emailId: json['EmailId'],
        plan: json['Plan'],
        subscription: json['Subscription'],
        actualCost: json['ActualCost'],
        serviceTax: json['ServiceTax'],
        totalAmount: json['TotalAmount'],
        paymentRefCode: json['paymentRefCode']
      );
    }

    InitiatePaymentEntity toEntity(){
      return InitiatePaymentEntity(
        countryCode: countryCode ?? '', 
        emailId: emailId ?? '', 
        plan: plan ?? '', 
        subscription: subscription ?? '', 
        actualCost: actualCost ?? 0.0, 
        serviceTax: serviceTax ?? '', 
        totalAmount: totalAmount ?? 0.0, 
        paymentRefCode: paymentRefCode ?? '');

    }
  }
