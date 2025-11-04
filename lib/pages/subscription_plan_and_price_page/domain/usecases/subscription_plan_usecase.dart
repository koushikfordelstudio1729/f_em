import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/subscription_plan_entity.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/repositories/subscription_plan_respository.dart';

class SubscriptionPlanAndPriceUsecase {
  final SubscriptionPlanAndPriceRespository _subscriptionPlanRespository;

  SubscriptionPlanAndPriceUsecase(this._subscriptionPlanRespository);

  Future<List<SubscriptionPlanAndPriceEntity>> call(String countryCode) async
  {
    return await _subscriptionPlanRespository.getSubscritpionPlanDetails(countryCode);
  }
  
  

  
}