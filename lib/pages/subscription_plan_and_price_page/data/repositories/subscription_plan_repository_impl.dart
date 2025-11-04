import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/datasources/subscription_plan_datasource.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/models/initiate_payment.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/subscription_plan_entity.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/repositories/subscription_plan_respository.dart';

import '../../domain/entities/initiate_payment_response_entity.dart';
import '../models/payment_response.dart';

class SubscriptionPlanAndPriceRepositoryImpl
    extends SubscriptionPlanAndPriceRespository {
  final SubscriptionPlanAndPriceDatasource _subscriptionPlanDatasource;

  SubscriptionPlanAndPriceRepositoryImpl(this._subscriptionPlanDatasource);

  @override
  Future<List<SubscriptionPlanAndPriceEntity>> getSubscritpionPlanDetails(
      String countryCode) async {
    final subscriptionPlanDetials = await _subscriptionPlanDatasource
        .getSubscritpionPlanDetails(countryCode);
    return subscriptionPlanDetials.map((e) => e.toEntity()).toList();
  }

  @override
  Future<InitiatePaymentResponseEntity?> initiatePaymentCall(
      InitiatePayment initiatePayment) async {
    final initiatePaymentresponse =
        await _subscriptionPlanDatasource.initiatePaymentCall(initiatePayment);
    return initiatePaymentresponse?.toEntity();
  }

  @override
  Future<CommonResponseEntity> paymentResponseData(
      PaymentResponse requestJson) async {
    final paymentResponse =
        await _subscriptionPlanDatasource.paymentresponseFromPayU(requestJson);
    return paymentResponse!.toEntity();
  }
}
