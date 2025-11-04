import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/environment/global_environment.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/app/viewmodel/subscriptio_plan_and_price_state.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/models/payment_response.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/initiate_payment_response_entity.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/entities/subscription_plan_entity.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/domain/usecases/subscription_plan_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/snackbar/app/views/error_snackbar_widget.dart';
import '../../../login_page/app/views/login_page.dart';
import '../../data/models/initiate_payment.dart';
import '../../domain/usecases/initiate_payment_usecase.dart';
import '../../domain/usecases/payment_response_usecase.dart';

class SubscriptionPlanAndPriceViewmodel
    extends StateNotifier<SubscriptioPlanAndPriceState> {
  final SubscriptionPlanAndPriceUsecase _usecase;
  final InitiatePaymentUsecase _initiatePaymentUsecase;
  final PaymentResponseUsecase _paymentResponseUsecase;

  SubscriptionPlanAndPriceViewmodel(
      this._usecase, this._initiatePaymentUsecase, this._paymentResponseUsecase)
      : super(SubscriptioPlanAndPriceState()) {
    initialize();
  }

  Future<void> initialize() async {
    state = state.copyWith(isLoading: true);
    CentralizedLocalStorageService _storageService;
    _storageService = CentralizedLocalStorageService();

    String countryCode;
    if (GlobalEnvironment.apiBaseUrl.startsWith('https://api.emsigner.com/') ||
        GlobalEnvironment.apiBaseUrl
            .startsWith('https://Mobapi.emsigner.com/')) {
      // state = state.copyWith(isLoading: false);

      String url = await _storageService.getData("selectedRegion");

      if (url.contains('us') ||
          url.contains('eu') ||
          url.contains('ae') ||
          url.contains('id')) {
        countryCode = 'US';
      } else {
        countryCode = 'In';
      }
    } else {
      countryCode = 'In';
    }
    final subsciptionPlanDetails = await _usecase.call(countryCode);
    _parsePlandPriceDetails(subsciptionPlanDetails);
  }

  Map<String, SubscriptionPlanAndPriceEntity> _parsePlandPriceDetails(
      List<SubscriptionPlanAndPriceEntity> subsciptionPlanAndPriceDetails) {
    String defaultSelectedPlan = '';
    Map<String, SubscriptionPlanAndPriceEntity> result =
        <String, SubscriptionPlanAndPriceEntity>{};
    for (var item in subsciptionPlanAndPriceDetails) {
      if (item.name == 'Essential') {
        defaultSelectedPlan =
            '${item.name} for ${item.price!.replaceAll('.0', '')}';
        result['Essential'] = item;

        state = state.copyWith(
            isLoading: false,
            subsciptionPlanAndPriceDetails: result,
            currentSelectedPlanName: defaultSelectedPlan,
            planName: item.name,
            price: item.price!);
        //
      } else if (item.name == 'Advanced') {
        result['Advanced'] = item;
      } else if (item.name == 'Professional') {
        result['Professional'] = item;
      } else if(item.name == 'Bharat') {
        result['Bharat'] = item;
      }else{
        continue;
      }
    }
    state = state.copyWith(
        isLoading: false,
        subsciptionPlanAndPriceDetails: result,
        currentSelectedPlanName: defaultSelectedPlan);

    // state= state.copyWith(currentSelectedPlanName: defaultSelectedPlan);
    return result;
  }

  Color getColor(String planName) {
    if (planName == 'Essential') {
      return AppColors.brandSecondary100;
    } else if (planName == 'Advanced') {
      return AppColors.accentPurple100;
    } else if(planName == 'Professional') {
      return AppColors.accentTeal100;
    } else{
      return AppColors.stateYellow100;
    }
  }

  Color getBorderColor(String planName) {
    if (planName == 'Essential') {
      return AppColors.brandSecondary900;
    } else if (planName == 'Advanced') {
      return AppColors.accentPurple900;
    } else if(planName == 'Professional') {
      return AppColors.accentTeal900;
    } else if(planName == 'Bharat') {
      return AppColors.stateYellow500;
    } else {
      return AppColors.brandSecondary900;
    }
  }

  void updateExpansion(String planName, String amount) {
    if (planName == 'Essential') {
      state = state.copyWith(
          isEssentialFeaturesExpanded: true,
          isAdvancedFeaturesExpanded: false,
          isProfessionalFeaturesExpanded: false,
          isBharatFeaturesExpanded: false,
          planName: planName,
          price: amount);
    } else if (planName == 'Advanced') {
      state = state.copyWith(
          isEssentialFeaturesExpanded: false,
          isAdvancedFeaturesExpanded: true,
          isProfessionalFeaturesExpanded: false,
          isBharatFeaturesExpanded: false,
          planName: planName,
          price: amount);
    } else if(planName == 'Professional') {
      state = state.copyWith(
          isEssentialFeaturesExpanded: false,
          isAdvancedFeaturesExpanded: false,
          isProfessionalFeaturesExpanded: true,
          isBharatFeaturesExpanded: false,
          planName: planName,
          price: amount);
    }else{
      state = state.copyWith(
        isAdvancedFeaturesExpanded: false,
        isEssentialFeaturesExpanded: false,
        isProfessionalFeaturesExpanded: false,
        isBharatFeaturesExpanded: true,
        planName: planName,
        price: amount,
      );
    }
  }

  Future<InitiatePaymentResponseEntity?> initiateThePayment(
      InitiatePayment initiatePayment, BuildContext context) async {
    try {
      state = state.copyWith(isLoading: true);
      CentralizedLocalStorageService _storageService;
      _storageService = CentralizedLocalStorageService();
      String countryCode;
      if(GlobalEnvironment.apiBaseUrl.startsWith('https://api.emsigner.com/') ||
        GlobalEnvironment.apiBaseUrl.startsWith('https://Mobapi.emsigner.com/')){
      String url = await _storageService.getData("selectedRegion");
      
      if (url.contains('us') ||
          url.contains('eu') ||
          url.contains('ae') ||
          url.contains('id')) {
        countryCode = 'US';
      } else {
        countryCode = 'IN';
      }
        }else{
          countryCode = 'IN';
        }
      final response = await _initiatePaymentUsecase.call(initiatePayment);
      if (response!.isSuccess!) {
        state =
            state.copyWith(isLoading: false, entity: response.paymentEntity!);

        return response;
      } else {
        state = state.copyWith(isLoading: false);
        final errorSnackbar = ErrorSnackbarWidget(
          message: response.messages![0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
      final errorSnackbar = ErrorSnackbarWidget(
        message: 'Something went wrong',
        duration: const Duration(seconds: 4),
      );
      ScaffoldMessenger.of(context)
          .showSnackBar(errorSnackbar.createSnackBar());
    }
    return null;
  }

  void getPaymentResponse(
      PaymentResponse request, BuildContext context, WidgetRef ref) async {
    try {
      state = state.copyWith(isLoading: true);
      final response = await _paymentResponseUsecase.call(request);

      if (response.isSuccess) {
        // Navigator.of(context).
        state = state.copyWith(isLoading: false);
        final successSnackbar = SuccessSnackbarWidget(
          message: response.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(successSnackbar.createSnackBar());

        Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => LoginPage()));
      } else {
        state = state.copyWith(isLoading: false);
        final errorSnackbar = ErrorSnackbarWidget(
          message: response.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
      // if(response.isSuccess){
      //   state = state.copyWith(isLoading: false);

      // }else{
      //   state = state.copyWith(isLoading: false);

      // }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
  }

  void updatePlanSelectionStatus(
      {required String planName, required String price}) {
    if (planName == 'Essential') {
      state = state.copyWith(
          isEssentialPlanSelected: true,
          isAdvancedPlanSelected: false,
          isProfessionalPlanSelected: false,
          isBharatPlanSelected:  false,
          currentSelectedPlanName: '$planName for $price',
          planName: planName,
          price: price);
    } else if (planName == 'Advanced') {
      state = state.copyWith(
          isEssentialPlanSelected: false,
          isAdvancedPlanSelected: true,
          isProfessionalPlanSelected: false,
          isBharatPlanSelected: false,
          currentSelectedPlanName: '$planName for $price',
          planName: planName,
          price: price);
    } else if(planName == 'Professional') {
      state = state.copyWith(
          isEssentialPlanSelected: false,
          isAdvancedPlanSelected: false,
          isProfessionalPlanSelected: true,
          isBharatPlanSelected: false,
          currentSelectedPlanName: '$planName for $price',
          planName: planName,
          price: price);
    } else if(planName == 'Bharat'){
      state = state.copyWith(
          isEssentialPlanSelected: false,
          isAdvancedPlanSelected: false,
          isProfessionalPlanSelected: false,
          isBharatPlanSelected: true,
          currentSelectedPlanName: '$planName for $price',
          planName: planName,
          price: price);
    }
    
  }

  bool getPlanSelectionStatus(String planName) {
    if (planName == 'Essential') {
      return state.isEssentialPlanSelected;
    } else if (planName == 'Advanced') {
      return state.isAdvancedPlanSelected;
    } else if(planName == 'Professional') {
      return state.isProfessionalPlanSelected;
    } else{
      return state.isBharatPlanSelected;
    }
  }

  bool getExpansionStatus(String planName) {
    if (planName == 'Essential') {
      return state.isEssentialFeaturesExpanded;
    } else if (planName == 'Advanced') {
      return state.isAdvancedFeaturesExpanded;
    } else if(planName == 'Professional'){
      return state.isProfessionalFeaturesExpanded;
    } else{
      return state.isBharatFeaturesExpanded;
    }
  }

  String getSelectedPlanAndPrice() {
    return state.currentSelectedPlanName;
  }
}
