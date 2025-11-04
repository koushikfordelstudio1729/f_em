import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/subscription_plan_entity.dart';

class SubscriptionPlanModel {
  final String? vasCurrencyType;
  final String? planCurrencyType;
  final String? price;
  final String? envelopePrice;
  final String? priceINR;
  final String? name;
  final String? vasCurrencyId;
  final String? planCurrencyId;
  final String? countryCode;
  final String? vasPrice;
  final String? planDiscount;
  final String? payCountryCode;
  final List<String>? planDetails;
  final List<String>? description;

  SubscriptionPlanModel({required this.vasCurrencyType, required this.planCurrencyType, required this.price, required this.envelopePrice, required this.priceINR, required this.name, required this.vasCurrencyId, required this.planCurrencyId, required this.countryCode, required this.vasPrice, required this.planDiscount, required this.payCountryCode, required this.planDetails, required this.description});
  
  Map<String, dynamic> toJson()
  {
    return {
      'vasCurrencyType':vasCurrencyType,
      'planCurrencyType':planCurrencyType,
      'price':price,
      'envelopePrice':envelopePrice,
      'priceINR':priceINR,
      'name':name,
      'vasCurrencyId':vasCurrencyId,
      'planCurrencyId': planCurrencyId,
      'countryCode': countryCode,
      'vasPrice': vasPrice,
      'planDiscount': planDiscount,
      'planDetails': planDetails,
      'description': description
    };
  }

  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json)
  {
    return SubscriptionPlanModel(
      vasCurrencyType: json['VasCurrencyType'],
      planCurrencyType:json['PlanCurrencyType'],
      price: json['Price'].toString(), 
      envelopePrice: json['envelope_price'].toString(), 
      priceINR: json['PriceINR'].toString(),
      name:json['name'], 
      vasCurrencyId: json['VasCurrencyId'].toString(), 
      planCurrencyId: json['PlanCurrencyId'].toString(), 
      countryCode: json['CountryCode'], 
      vasPrice: json['VasPrice'].toString(), 
      planDiscount: json['PlanDiscount'].toString(), 
      payCountryCode:json['payCountryCode'], 
      planDetails:  List<String>.from((json['PlanDetails'])??[]), 
      description: []
      );
  }

  SubscriptionPlanAndPriceEntity toEntity()
  {
    return SubscriptionPlanAndPriceEntity(price: price, priceINR: priceINR, name: name, vasPrice: vasPrice, planDiscount: planDiscount, planDetails: planDetails);
  }
}