import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/data/models/common_response.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/models/initiate_payment.dart';
import 'package:em_signer_flutter/pages/subscription_plan_and_price_page/data/models/subscription_plan_model.dart';
import 'package:flutter/material.dart';
import '../models/initiate_payment_response_model.dart';
import '../models/payment_response.dart';

class SubscriptionPlanAndPriceDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  SubscriptionPlanAndPriceDatasource(this._dioClient, this._errorHandler);

  Future<CommonResponse?> paymentresponseFromPayU(PaymentResponse json) async {
    try {
      final url = ApiEndpoints.paymentresponseUrl.path;
      print('Final API data:::::::::: ${json.payuResponse.toJson()}');

      final response =
          await _dioClient.dio.post(url, data: json.payuResponse.toJson());
      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null) {
        return CommonResponse.fromJson(response.data);
      } else {
        return CommonResponse.fromJson(response.data);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return null;
    }
  }

  Future<InitiatePaymentResponseModel?> initiatePaymentCall(
      InitiatePayment initiate) async {
    try {
      final url = ApiEndpoints.paymentInitiateUrl.path;

      final response = await _dioClient.dio.post(url, data: initiate.toJson());
      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return InitiatePaymentResponseModel.fromJson(response.data);
      } else {
        return InitiatePaymentResponseModel.fromJson(response.data);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return null;
    }
  }

  Future<List<SubscriptionPlanModel>> getSubscritpionPlanDetails(
      String countryCode) async {
    try {
      final url = ApiEndpoints.getSubscriptionPlanUrl.path;

      final response =
          await _dioClient.dio.post(url, data: {'CountryCode': countryCode});
      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return (response.data['Response'] as List)
            .map((e) => SubscriptionPlanModel.fromJson(e))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return [];
    }
  }
}
