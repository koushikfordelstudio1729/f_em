import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/entities/create_account_response.dart';
import 'package:em_signer_flutter/pages/signup_page/domain/entities/disposable_email_response.dart';
import 'package:flutter/foundation.dart';

class CreateAccountDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  CreateAccountDatasource(
    this._dioClient,
    this._errorHandler,
  );

  Future<DisposableEmailResponse> checkDisposableEmail(String email) async {
    try {
      final dio = Dio();
      dio.options.headers = {
        'X-RapidAPI-Key': '7e7fff98cdmsh059a6f20b5e9e4cp11e57fjsn608bd6fbfbd1',
        'X-RapidAPI-Host': 'mailcheck.p.rapidapi.com'
      };
      // final url = await 'https://mailcheck.p.rapidapi.com/';
      final response = await dio.get('https://mailcheck.p.rapidapi.com/',
          queryParameters: {'domain': email});

      if (response.statusCode == 200) {
        return DisposableEmailResponse.fromJson(response.data);
      } else {
        throw Exception('Failed to check disposable email');
      }
    } on DioException catch (e) {
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(type: CustomErrorType.network, message: message);
    } catch (e) {
      final message = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<CreateAccountResponse> createAccountWithEmailAndPassword(
      String name, String email, String password, String dataRegion) async {
    try {
      final url = ApiEndpoints.signUp.path;
      final response = await _dioClient.dio.post(
        url,
        data: {
          'Name': name,
          "Password": password,
          "EmailId": email,
        },
      );

      return CreateAccountResponse.fromJson(response.data, null);
    } on DioException catch (e) {
      String errorMessage = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: errorMessage,
        type: e.type == DioExceptionType.connectionTimeout ||
                e.type == DioExceptionType.sendTimeout ||
                e.type == DioExceptionType.receiveTimeout
            ? CustomErrorType.timeout
            : CustomErrorType.network,
      );
    } catch (e) {
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<CreateAccountResponse> createAccountWithGoogleAccessToken(
      String token) async {
    try {
      final url = ApiEndpoints.signUp.path;
      // Enhanced request debugging
      print('=== Google Signup Request Details ===');
      print('URL: $url');
      print('Token Length: ${token.length}');

      // Create and log request body
      final Map<String, dynamic> requestBody = {
        'GoogleAccessKey': token.trim(), // Ensure no whitespace
      };
      print('Request Body: ${json.encode(requestBody)}');

      final response = await _dioClient.dio.post(
        url,
        data: json.encode(requestBody),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      // Log response details
      print('=== Response Details ===');
      print('Status Code: ${response.statusCode}');
      print('Response Headers: ${response.headers}');
      print('Response Body: ${response.data}');

      final createAccountResponse =
          CreateAccountResponse.fromJson(response.data, token);

      // Log parsed response
      print('Parsed Response:');
      print('IsSuccess: ${createAccountResponse.isSuccess}');
      print('Messages: ${createAccountResponse.messages}');

      return createAccountResponse;
    } on DioException catch (e) {
      print('=== Dio Error Details ===');
      print('Error Type: ${e.type}');
      print('Error Message: ${e.message}');
      print('Error Response: ${e.response?.data}');

      String errorMessage = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: errorMessage,
        type: e.type == DioExceptionType.connectionTimeout ||
                e.type == DioExceptionType.sendTimeout ||
                e.type == DioExceptionType.receiveTimeout
            ? CustomErrorType.timeout
            : CustomErrorType.network,
      );
    } catch (e, stackTrace) {
      print('=== Generic Error Details ===');
      print('Error: $e');
      print('Stack Trace: $stackTrace');

      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<CreateAccountResponse> createAccountWithMicrosoftAccessToken(
      String microsoftAccessKey) async {
    try {
      final url = ApiEndpoints.signUp.path;
      // Enhanced request debugging
      print('=== Microsoft Signup Request Details ===');
      print('URL: $url');
      print('Token Length: ${microsoftAccessKey.length}');

      // Create and log request body
      final Map<String, dynamic> requestBody = {
        'MicrosoftAccessKey': microsoftAccessKey.trim(), // Ensure no whitespace
      };
      print('Request Body: ${json.encode(requestBody)}');

      final response = await _dioClient.dio.post(
        url,
        data: json.encode(requestBody),
        options: Options(
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
          },
        ),
      );

      // Log response details
      print('=== Response Details ===');
      print('Status Code: ${response.statusCode}');
      print('Response Headers: ${response.headers}');
      print('Response Body: ${response.data}');

      final createAccountResponse =
          CreateAccountResponse.fromJson(response.data, microsoftAccessKey);

      // Log parsed response
      print('Parsed Response:');
      print('IsSuccess: ${createAccountResponse.isSuccess}');
      print('Messages: ${createAccountResponse.messages}');

      return createAccountResponse;
    } on DioException catch (e) {
      print('=== Dio Error Details ===');
      print('Error Type: ${e.type}');
      print('Error Message: ${e.message}');
      print('Error Response: ${e.response?.data}');

      String errorMessage = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: errorMessage,
        type: e.type == DioExceptionType.connectionTimeout ||
                e.type == DioExceptionType.sendTimeout ||
                e.type == DioExceptionType.receiveTimeout
            ? CustomErrorType.timeout
            : CustomErrorType.network,
      );
    } catch (e, stackTrace) {
      print('=== Generic Error Details ===');
      print('Error: $e');
      print('Stack Trace: $stackTrace');

      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }

  // Future<CreateAccountResponse> createAccountWithMicrosoftAccessToken(
  //     String microsoftAccessKey) async {
  //   try {
  //     final url = ApiEndpoints.signUp.path;
  //     final response = await _dioClient.dio.post(
  //       url,
  //       data: {'MicrosoftAccessKey': microsoftAccessKey},
  //     );

  //     return CreateAccountResponse.fromJson(response.data);
  //   } on DioException catch (e) {
  //     String errorMessage = _errorHandler.handleNetworkError(e);
  //     throw CustomException(
  //       message: errorMessage,
  //       type: e.type == DioExceptionType.connectionTimeout ||
  //               e.type == DioExceptionType.sendTimeout ||
  //               e.type == DioExceptionType.receiveTimeout
  //           ? CustomErrorType.timeout
  //           : CustomErrorType.network,
  //     );
  //   } catch (e) {
  //     final errorMessage = _errorHandler.handleGenericError(e);
  //     throw CustomException(
  //       message: errorMessage,
  //       type: CustomErrorType.generic,
  //     );
  //   }
  // }
}
