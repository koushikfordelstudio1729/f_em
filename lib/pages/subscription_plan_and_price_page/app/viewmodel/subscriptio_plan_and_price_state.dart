import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/initiate_payment_response_entity.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/subscription_plan_entity.dart';

class SubscriptioPlanAndPriceState {
  final Map<String,SubscriptionPlanAndPriceEntity>? subsciptionPlanAndPriceDetails;
  
   final bool isLoading;
   final bool isEssentialFeaturesExpanded;
   final bool isAdvancedFeaturesExpanded;
   final bool isProfessionalFeaturesExpanded;
   final bool isBharatFeaturesExpanded;
   final bool isEssentialPlanSelected;
   final bool isAdvancedPlanSelected;
   final bool isProfessionalPlanSelected;
   final bool isBharatPlanSelected;
   final String currentSelectedPlanName;
   final String planName;
   final String price;
   final InitiatePaymentEntity? entity;
   
  SubscriptioPlanAndPriceState(
    { this.isLoading = false,  
      this.isEssentialFeaturesExpanded =false,
      this.isAdvancedFeaturesExpanded =false,
      this.isProfessionalFeaturesExpanded =false,
      this.subsciptionPlanAndPriceDetails,
      this.isEssentialPlanSelected =true,
      this.isAdvancedPlanSelected =false,
      this.isProfessionalPlanSelected =false,
      this.isBharatFeaturesExpanded = false,
      this.isBharatPlanSelected = false,
      this.currentSelectedPlanName ='',
      this.planName= '',
      this.price= '',
      this.entity,
    

    });

  SubscriptioPlanAndPriceState copyWith(
    {
      Map<String,SubscriptionPlanAndPriceEntity>? subsciptionPlanAndPriceDetails,
       bool? isEssentialFeaturesExpanded,
       bool? isAdvancedFeaturesExpanded,
       bool? isProfessionalFeaturesExpanded, 
       bool? isBharatFeaturesExpanded,
       bool? isLoading,
       bool? isEssentialPlanSelected,
       bool? isAdvancedPlanSelected,
       bool? isProfessionalPlanSelected,
       bool? isBharatPlanSelected,
      String? currentSelectedPlanName,
      String? planName,
      String? price,
      InitiatePaymentEntity? entity,
    }
  )
  {
    return SubscriptioPlanAndPriceState(
      subsciptionPlanAndPriceDetails: subsciptionPlanAndPriceDetails??this.subsciptionPlanAndPriceDetails,
      isEssentialFeaturesExpanded: isEssentialFeaturesExpanded??this.isEssentialFeaturesExpanded,
      isAdvancedFeaturesExpanded:isAdvancedFeaturesExpanded??this.isAdvancedFeaturesExpanded,
      isProfessionalFeaturesExpanded:isProfessionalFeaturesExpanded??this.isProfessionalFeaturesExpanded,
      isBharatFeaturesExpanded: isBharatFeaturesExpanded??this.isBharatFeaturesExpanded,
      isEssentialPlanSelected: isEssentialPlanSelected??this.isEssentialPlanSelected,
      isAdvancedPlanSelected: isAdvancedPlanSelected??this.isAdvancedPlanSelected,
      isProfessionalPlanSelected: isProfessionalPlanSelected??this.isProfessionalPlanSelected,
      isBharatPlanSelected: isBharatPlanSelected??this.isBharatPlanSelected,
      isLoading: isLoading??this.isLoading,
      currentSelectedPlanName: currentSelectedPlanName??this.currentSelectedPlanName,
      price: price ?? this.price,
      planName: planName ?? this.planName,
      entity: entity ?? this.entity,

    );
  }

}