import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:em_signer_flutter/commons/config/api_config.dart';
import 'package:em_signer_flutter/commons/constants/app_constants.dart';
import 'package:em_signer_flutter/commons/presenters/providers/data_repository_provider.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../utils/services/notification_service.dart';
import 'centralized_local_storage_service.dart';

late CentralizedLocalStorageService _localStorageService;

class DioClient {
  final Dio _dio;
  final Ref _ref;
  // final NavigationService _navigationService;
  final NotificationService _notificationService;
  final ApiConfig _apiConfig;

  DioClient(
    this._ref,
    // this._navigationService,
    this._notificationService,
    this._apiConfig,
  ) : _dio = Dio(
          BaseOptions(
            baseUrl: ApiConfig.baseUrl,
            connectTimeout: const Duration(seconds: ApiConfig.timeoutSeconds),
            receiveTimeout: const Duration(seconds: ApiConfig.timeoutSeconds),
          ),
        ) {
    (_dio.httpClientAdapter as IOHttpClientAdapter).onHttpClientCreate =
        (HttpClient client) {
      client.badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
      return client;
    };

    _dio.interceptors.add(InterceptorsWrapper(
      onRequest: (options, handler) async {
        print("inside request interceptor:");
        print("=== Request Details ===");
        print("Path: ${options.path}");
        print("Method: ${options.method}");
        print("Headers before: ${options.headers}");
        String deviceInformation = await getDeviceDetails();

        try {
          final requiresAuth = ApiConfig.isAuthRequired(options.path);

          options.path = await _apiConfig.getApiUrl(options.path);
          _localStorageService = CentralizedLocalStorageService();
          final fcmtoken = await _localStorageService.getData('FCMTOKEN');
          options.headers['AppName'] = AppConstants.appNameHeader;
          options.headers['SecretKey'] = AppConstants.secretKeyHeader;
          options.headers['DeviceInfo'] = deviceInformation;

          options.headers['Content-Type'] = 'application/json';
          options.headers['Accept'] = 'application/json';

          // Special handling for signup/login endpoints
          if (options.path.contains('signUp') ||
              options.path.contains('login')) {
            print("=== Processing Auth Request ===");

            options.headers['DeviceId'] = fcmtoken;
            // Check if this is a Google Sign-In request
            if (options.data is Map &&
                options.data['GoogleAccessKey'] != null) {
              print("=== Google Sign-In Request ===");
              print("Token Length: ${options.data['GoogleAccessKey'].length}");

              // Ensure content type and accept headers are set
              options.headers['Content-Type'] = 'application/json';
              options.headers['Accept'] = 'application/json';

              // Log the complete request
              print("Final URL: ${options.path}");
              print("Final Headers: ${options.headers}");
              print("Request Body: ${options.data}");
            }
          }

          if (requiresAuth) {
            // Directly fetching the token from the repository
            final token = await _ref
                .read(centralizedDataRepositoryProvider)
                .getAuthToken();
            if (token != null) {
              options.headers['Authorization'] = 'Basic $token';
            } else {
              // If token is missing, reject the request
              return handler.reject(
                DioException(
                  requestOptions: options,
                  error: 'Authorization token is missing',
                ),
              );
            }
          }

          print("=== Final Request Configuration ===");
          print("URL: ${options.path}");
          print("Headers: ${options.headers}");
          print("Body: ${options.data}");

          handler.next(options);
        } catch (e) {
          print("=== Request Error ===");
          print("Error: $e");
          handler.reject(
            DioException(
              requestOptions: options,
              error: e.toString(),
            ),
          );
        }
      },
      onResponse: (response, handler) {
        print("=== Response Details ===");
        print("Status Code: ${response.statusCode}");
        print("Headers: ${response.headers}");
        print("Body: ${response.data}");
        handler.resolve(response);
      },
      onError: (DioException error, handler) async {
        print("=== Error Details ===");
        print("Error Type: ${error.type}");
        print("Error Message: ${error.message}");
        print("Status Code: ${error.response?.statusCode}");
        print("Error Response: ${error.response?.data}");

        if (error.response?.statusCode == 401 ||
            error.response?.statusCode == 403) {
          const message = 'Your session has expired. Please log in again.';
          print(message);
          await _redirectToLogin(message);
        } else if (error.response?.statusCode == 440) {
          const message =
              'Due to inactivity, you have been logged out of your account.';
          print(message);
          await _redirectToLogin(message);
        } else {
          handler.next(error);
        }
      },
    ));

    _dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      requestHeader: true,
      responseHeader: true,
      error: true,
      logPrint: (object) {
        print('DIO LOG: $object');
      },
    ));
  }

  Future<void> _redirectToLogin(String message) async {
    await _ref.read(centralizedDataRepositoryProvider).logout();
    await _ref.read(authProvider.notifier).logout();
    _notificationService.showErrorSnackBar(message);
  }

  Dio get dio => _dio;

  Future<String> getDeviceDetails() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    late String deviceInformation;

    try {
      if (Platform.isAndroid) {
        // Android devices
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        print('Running on ${androidInfo.model}'); // e.g., Pixel 6
        print('Brand: ${androidInfo.brand}'); // e.g., Google
        print('Android version: ${androidInfo.version.release}'); // e.g., 13
        print('SDK: ${androidInfo.version.sdkInt}');
        deviceInformation =
            'Android, ${androidInfo.brand}, ${androidInfo.model}, ${androidInfo.version.release}';
        print('Device information $deviceInformation');
        // e.g., 33
      } else if (Platform.isIOS) {
        // iOS devices
        IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
        print('Running on ${iosInfo.model}'); // e.g., iPhone 14
        print('System name: ${iosInfo.systemName}'); // e.g., iOS
        print('System version: ${iosInfo.systemVersion}'); // e.g., 16.2
        // print('Device name: ${iosInfo.name}');
        deviceInformation =
            'iOS, Apple, ${iosInfo.model}, ${iosInfo.systemVersion} ';
        // e.g., 33
      }
    } catch (e) {
      print('Error getting device info: $e');
      deviceInformation = '';
    }
    return deviceInformation;
  }
}
