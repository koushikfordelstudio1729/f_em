import '../../../all_envelopes/domain/entities/common_response_entity.dart';
import '../../data/models/payment_response.dart';
import '../repositories/subscription_plan_respository.dart';

class PaymentResponseUsecase {
  final SubscriptionPlanAndPriceRespository _subscriptionRepository;

  PaymentResponseUsecase(this._subscriptionRepository);

  Future<CommonResponseEntity> call(PaymentResponse request) async{
   return await  _subscriptionRepository.paymentResponseData(request);
  }

  
}