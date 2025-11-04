import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/viewmodel/subscriptio_plan_and_price_state.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/viewmodel/subscription_plan_and_price_viewmodel.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/datasources/subscription_plan_datasource.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/repositories/subscription_plan_repository_impl.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/usecases/initiate_payment_usecase.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/usecases/payment_response_usecase.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/usecases/subscription_plan_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final subscriptionPlanAndPriceProvider = StateNotifierProvider<SubscriptionPlanAndPriceViewmodel,SubscriptioPlanAndPriceState>((ref)
{
  final usecase = ref.read(subscriptionPlanPriceUsecase);
  final paymentUsecase = ref.read(paymentInitiateUsecase);
  final paymentresponseUsecase = ref.read(paymentResponseUsecase);
  return SubscriptionPlanAndPriceViewmodel(usecase, paymentUsecase, paymentresponseUsecase);
}
);
final subscriptionPlanPriceDatasoruceProvider = Provider((ref)
{
 final errorHandler = ref.read(errorHandlerProvider);
 final dioClient = ref.read(dioClientProvider);
  return SubscriptionPlanAndPriceDatasource(dioClient,errorHandler);
  
});

final initiatePaymentRepositoryProvider = Provider((ref) {
return SubscriptionPlanAndPriceRepositoryImpl(ref.read(subscriptionPlanPriceDatasoruceProvider)); 
});

final paymentRepositoryProvider = Provider((ref){
  return SubscriptionPlanAndPriceRepositoryImpl(ref.read(subscriptionPlanPriceDatasoruceProvider));
});

final subscriptionPlanPriceRepositoryProvider = Provider((ref)
{
  return SubscriptionPlanAndPriceRepositoryImpl(ref.read(subscriptionPlanPriceDatasoruceProvider)); 
}
);

final paymentResponseUsecase = Provider((ref){
  return PaymentResponseUsecase(ref.read(paymentRepositoryProvider));
});

final paymentInitiateUsecase = Provider((ref){
  return InitiatePaymentUsecase(ref.read(initiatePaymentRepositoryProvider));
});

final subscriptionPlanPriceUsecase = Provider((ref)
{
  return SubscriptionPlanAndPriceUsecase(ref.read(subscriptionPlanPriceRepositoryProvider));
}
);