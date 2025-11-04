import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/data/models/login_modes_model.dart';
import 'package:em_signer_flutter/commons/data/models/login_response.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/login_page/domain/entities/change_password_response.dart';

import '../../../profile_page/data/model/login_with_mobile_otp_model.dart';
import '../../../profile_page/data/model/password_settings_model.dart';

class LoginDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  LoginDatasource(
    this._dioClient,
    this._errorHandler,
  );

  // Method to handle login and map response to TokenModel
  Future<LoginResponse> loginWithEmailAndPassword(
      String email, String password) async {
    final url = ApiEndpoints.login.path;

    try {
      final response = await _dioClient.dio.post(url, data: {
        'UserName': email,
        'Password': password,
      });

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return LoginResponse.fromJson(
            Map<String, dynamic>.from(response.data), '', '');
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      print(
          'DioException Occured in loginWithEmailAndPassword in LoginDataSource : ${e.toString()}');
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      print(
          'Error Occured in loginWithEmailAndPassword in LoginDataSource : ${e.toString()}');
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  Future<LoginResponse> twoFactorAuthenticationWithOtp(
      String email, String otp) async {
    final url = ApiEndpoints.loginWithOtp.path;

    try {
      final response = await _dioClient.dio.post(url, data: {
        'EmailId': email,
        'OTP': otp,
      });

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return LoginResponse.fromJson(
            Map<String, dynamic>.from(response.data), '', '');
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      print(
          'DioException Occured in twoFactorAuthenticationWithOtp in LoginDataSource : ${e.toString()}');
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      print(
          'Error Occured in twoFactorAuthenticationWithOtp in LoginDataSource : ${e.toString()}');
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  Future<LoginResponse> loginWithSubscriberIDP(String idpAccessToken) async {
    final url = ApiEndpoints.login.path;
    print(idpAccessToken);

    try {
      final response = await _dioClient.dio.post(
        url,
        options: Options(
          headers: {
            'SubscriberIDPAccessToken': idpAccessToken,
          },
        ),
      );

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return LoginResponse.fromJson(
            Map<String, dynamic>.from(response.data), '', '');
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      print(
          'DioException Occured in loginWithGoogleAccessToken in LoginDataSource : ${e.toString()}');
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      print(
          'Error Occured in loginWithGoogleAccessToken in LoginDataSource : ${e.toString()}');
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  // Method to handle login with Google Access Token and map response to TokenModel
  Future<LoginResponse> loginWithGoogleAccessToken(
      String googleAccessToken) async {
    final url = ApiEndpoints.login.path;
    print(googleAccessToken);

    try {
      final response = await _dioClient.dio.post(
        url,
        options: Options(
          headers: {
            'GoogleAccessKey': googleAccessToken,
          },
        ),
      );

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return LoginResponse.fromJson(
            Map<String, dynamic>.from(response.data), googleAccessToken, '');
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      print(
          'DioException Occured in loginWithGoogleAccessToken in LoginDataSource : ${e.toString()}');
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      print(
          'Error Occured in loginWithGoogleAccessToken in LoginDataSource : ${e.toString()}');
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

// Method to handle login with Microsoft Access Token and map response to TokenModel
  Future<LoginResponse> loginWithMicrosoftAccessToken(
      String microsoftAccessToken) async {
    final url = ApiEndpoints.login.path;
    print(microsoftAccessToken);

    try {
      final response = await _dioClient.dio.post(
        url,
        options: Options(
          headers: {
            'MicrosoftAccessKey': microsoftAccessToken,
          },
        ),
      );

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return LoginResponse.fromJson(
            Map<String, dynamic>.from(response.data), '', microsoftAccessToken);
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      print(
          'DioException Occured in loginWithMicrosoftAccessToken in LoginDataSource : ${e.toString()}');
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      print(
          'Error Occured in loginWithMicrosoftAccessToken in LoginDataSource : ${e.toString()}');
      throw CustomException(
        message: e.toString(),
        type: CustomErrorType.generic,
      );
    }
  }

  Future<LoginModesModel> getLoginModes(
      String? email, String? selectedRegion) async {
    try {
      final url = ApiEndpoints.loginModes.path;

      final response = await _dioClient.dio.get(url, queryParameters: {
        'emailid': email ?? '',
      });

      if (response.statusCode == 200 &&
          response.data['Response'] != null &&
          response.data['IsSuccess'] == true) {
        print('Login Modes Response: ${response.data['Response']}');
        return LoginModesModel.fromJson(response.data['Response']);
      } else {
        throw CustomException(
          message: response.data['Messages'][0],
          type: CustomErrorType.noData,
        );
      }
    } on DioException catch (e) {
      String errorMessage = _errorHandler.handleNetworkError(e);

      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        throw CustomException(
          message: errorMessage,
          type: CustomErrorType.timeout,
        );
      } else if (e.type == DioExceptionType.connectionError) {
        throw CustomException(
          message: errorMessage,
          type: CustomErrorType.network,
        );
      }

      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.network,
      );
    } catch (e) {
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<ChangePasswordResponse> changePasswordWhileLogin(
      String emailId, String currentPassword, String newPassword) async {
    try {
      final url = ApiEndpoints.changePassword.path;

      final response = await _dioClient.dio.post(url, data: {
        'EmailId': emailId,
        'CurrentPassword': currentPassword,
        'NewPassword': newPassword,
      });

      if (response.data["IsSuccess"] == true && response.statusCode == 200) {
        // Create ChangePasswordResponse directly from the main response data
        return ChangePasswordResponse(
          isSuccess: response.data["IsSuccess"],
          messages: List<String>.from(response.data["Messages"] ?? []),
          errorCode: response.data["ErrorCode"],
          response: response
              .data["Response"], // This is now handled correctly as a boolean
        );
      } else {
        throw CustomException(message: response.data["Messages"][0]);
      }
    } on DioException catch (e) {
      String errorMessage = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.network,
      );
    } catch (e) {
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<PasswordSettingsModel> fetchChangePwdSettings(String email) async {
    final url = ApiEndpoints.getPasswordSettingUrl.path;
    final respone =
        await _dioClient.dio.get(url, queryParameters: {'userid': email});

    if (respone.statusCode == 200 &&
        respone.data['Response'] != null &&
        respone.data['Response'] != null) {
      return PasswordSettingsModel.fromJson(
          Map<String, dynamic>.from(respone.data['Response']));
    } else {
      throw Exception('Failed to change the password.');
    }
  }

  Future<LoginWithMobileOTPModel> loginWithMobileOtp(String emailId) async {
    try {
      final url = ApiEndpoints.loginWithMobileOtp.path;

      final response = await _dioClient.dio.get(url, queryParameters: {
        'emailId': emailId,
      });

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return LoginWithMobileOTPModel.fromJson(response.data);
      } else {
        throw CustomException(message: response.data["Messages"][0]);
      }
    } on DioException catch (e) {
      String errorMessage = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.network,
      );
    } catch (e) {
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<bool> forgotPassword(String emailId) async {
    try {
      final url = ApiEndpoints.forgotPassword.path;

      final response = await _dioClient.dio.get(url, queryParameters: {
        'emailId': emailId,
      });

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != [] &&
          response.statusCode == 200) {
        return response.data['Response'] as bool;
      } else {
        throw CustomException(message: response.data["Messages"][0]);
      }
    } on DioException catch (e) {
      String errorMessage = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.network,
      );
    } catch (e) {
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }
}
