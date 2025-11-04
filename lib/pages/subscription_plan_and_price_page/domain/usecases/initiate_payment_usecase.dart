import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/models/initiate_payment.dart';

import '../entities/initiate_payment_response_entity.dart';
import '../repositories/subscription_plan_respository.dart';

class InitiatePaymentUsecase {
  final SubscriptionPlanAndPriceRespository _subscriptionRepository;

  InitiatePaymentUsecase(this._subscriptionRepository);

  Future<InitiatePaymentResponseEntity?> call(InitiatePayment initiatePayment) async{
    return await _subscriptionRepository.initiatePaymentCall(initiatePayment);

  }

}