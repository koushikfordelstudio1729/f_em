import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/models/initiate_payment.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/subscription_plan_entity.dart';

import '../../../all_envelopes/domain/entities/common_response_entity.dart';
import '../../data/models/payment_response.dart';
import '../entities/initiate_payment_response_entity.dart';

abstract class SubscriptionPlanAndPriceRespository {
  Future<List<SubscriptionPlanAndPriceEntity>> getSubscritpionPlanDetails(String countryCode);
  Future<InitiatePaymentResponseEntity?> initiatePaymentCall(InitiatePayment initiatePayment);
  Future<CommonResponseEntity> paymentResponseData(PaymentResponse requestJson);

}