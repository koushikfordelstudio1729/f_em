import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/data/models/data_region_model.dart';
import 'package:em_signer_flutter/commons/data/models/hsm_certificate_model.dart';
import 'package:em_signer_flutter/commons/data/models/user_model.dart';
import 'package:em_signer_flutter/commons/domain/entities/hsm_certificate_entity.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';

class CentralizedDatasource {
  final DioClient dioClient;
  final ErrorHandler errorHandler; // Inject ErrorHandler

  CentralizedDatasource({
    required this.dioClient,
    required this.errorHandler,
  });

  Future<bool> resetPassword(String email) async {
    final url = ApiEndpoints.resetPassword.path;

    try {
      final response = await dioClient.dio.post(url, data: {
        'emailId': email,
      });

      if (response.statusCode == 200 && response.data['Response'] != null) {
        return response.data['Response'];
      } else {
        throw Exception('Failed to reset password. Please try again.');
      }
    } catch (e) {
      if (e is DioException) {
        errorHandler.handleNetworkError(e);
      } else {
        errorHandler.handleGenericError(e);
      }
      throw Exception('Error during password reset.');
    }
  }

  Future<bool> changePassword(
      String email, String currentPassword, String newPassword) async {
    final url = ApiEndpoints.changePassword.path;

    try {
      final response = await dioClient.dio.post(url, data: {
        'EmailId': email,
        'CurrentPassword': currentPassword,
        'NewPassword': newPassword,
      });

      if (response.statusCode == 200 && response.data['Response'] != null) {
        return response.data['Response'];
      } else {
        throw Exception('Failed to change password. Please try again.');
      }
    } catch (e) {
      if (e is DioException) {
        errorHandler.handleNetworkError(e);
      } else {
        errorHandler.handleGenericError(e);
      }
      throw Exception('Error during password change.');
    }
  }

  Future<UserModel> getUserProfile() async {
    try {
      final url = ApiEndpoints.userProfile.path;
      final response = await dioClient.dio.get(url);

      if (response.statusCode == 200 &&
          response.data['IsSuccess'] == true &&
          response.data['Response'] != null) {
        return UserModel.fromJson(response.data['Response']);
      } else {
        throw Exception('Failed to get user profile. Please try again.');
      }
    } catch (e) {
      if (e is DioException) {
        errorHandler.handleNetworkError(e);
      } else {
        errorHandler.handleGenericError(e);
      }
      throw CustomException(
          message: 'Could not fetch user profile. Please try again.');
    }
  }

  Future<List<DataRegionModel>> getDataRegions(String? email) async {
    try {
      final url = ApiEndpoints.regionUrl.path;

      final response = await dioClient.dio.get(
        url,
        queryParameters: {
          'emailId': email ?? '',
        },
        options: Options(
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );

      if (response.statusCode == 200 && response.data['Response'] != null
          ) {
        return (response.data['Response'] as List)
            .map((e) => DataRegionModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        return [];
        
        // throw CustomException(
        //   message: 'No data regions found for this email.',
        //   type: CustomErrorType.noData,
        // );
      }
    } on DioException catch (e) {
      String errorMessage = errorHandler.handleNetworkError(e);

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
      final errorMessage = errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<List<HsmCertificateModel>> getHsmCertificates() async {
    try {
      final url = ApiEndpoints.getHsmCertificates.path;
      final response = await dioClient.dio.get(url);

      if (response.statusCode == 200 &&
          response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return (response.data['Response'] as List)
            .map((e) => HsmCertificateModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        return [];
      }
    } catch (e) {
      if (e is DioException) {
        errorHandler.handleNetworkError(e);
      } else {
        errorHandler.handleGenericError(e);
      }
      throw Exception('Error during get HSM certificates.');
    }
  }

  Future<bool> validateHsmCertificatePin(
      HsmCertificateEntity hsmCertificate, String pin) async {
    try {
      final url = ApiEndpoints.validateHsmCertificatePin.path;
      final response = await dioClient.dio.post(
        url,
        data: {
          'ProfileId': hsmCertificate.profileId,
          'Password': pin,
        },
      );

      return (response.data['Response'] as bool);
    } catch (e) {
      if (e is DioException) {
        errorHandler.handleNetworkError(e);
      } else {
        errorHandler.handleGenericError(e);
      }
      throw Exception('Error during get HSM certificates.');
    }
  }

  Future<bool> setHsmCertificatePin(
      HsmCertificateEntity hsmCertificate, String pin) async {
    try {
      final url = ApiEndpoints.setHsmCertificatePin.path;
      final response = await dioClient.dio.post(
        url,
        data: {
          'ProfileId': hsmCertificate.profileId,
          'Password': pin,
        },
      );

      return (response.data['Response'] == 1) ? true : false;
    } catch (e) {
      if (e is DioException) {
        errorHandler.handleNetworkError(e);
      } else {
        errorHandler.handleGenericError(e);
      }
      throw Exception('Error during get HSM certificates.');
    }
  }
}
