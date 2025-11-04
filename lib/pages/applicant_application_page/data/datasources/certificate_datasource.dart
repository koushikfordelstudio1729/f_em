import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/entities/certificate_entity.dart';

abstract class CertificateDataSource {
  Future<CertificateEntity?> getCertificate(String certificateId);
  Future<bool> downloadCertificate(String certificateId, String password);
  Future<bool> sendPasswordReset(String email);
}

class CertificateRemoteDataSource implements CertificateDataSource {
  final DioClient _dio;
  final ErrorHandler _errorHandler;

  CertificateRemoteDataSource(this._dio, this._errorHandler);

  @override
  Future<CertificateEntity?> getCertificate(String certificateId) async {
    try {
      // final response = await _dio.get('/certificates/$certificateId');

      // if (response.statusCode == 200 && response.data != null) {
      //   return CertificateEntity.fromJson(response.data);
      // }
      return null;
    } catch (e) {
      // _errorHandler.handleError(e);
      throw Exception('Failed to get certificate: ${e.toString()}');
    }
  }

  @override
  Future<bool> downloadCertificate(
      String certificateId, String password) async {
    try {
      // final response = await _dio.post(
      //   '/certificates/$certificateId/download',
      //   data: {
      //     'password': password,
      //   },
      //   options: Options(
      //     responseType: ResponseType.bytes,
      //   ),
      // );

      // if (response.statusCode == 200) {
      //   // TODO: Handle file download logic here
      //   // You might want to save the file to device storage
      //   // or return the file data to be handled by the platform
      //   return true;
      // }
      return true;
    } catch (e) {
      // _errorHandler.handleError(e);
      if (e is DioException) {
        if (e.response?.statusCode == 401) {
          throw Exception(
              'Invalid password. Please check your password and try again.');
        } else if (e.response?.statusCode == 404) {
          throw Exception('Certificate not found.');
        }
      }
      throw Exception('Failed to download certificate: ${e.toString()}');
    }
  }

  @override
  Future<bool> sendPasswordReset(String email) async {
    try {
      // final response = await _dio.post(
      //   '/auth/forgot-password',
      //   data: {
      //     'email': email,
      //   },
      // );

      // if (response.statusCode == 200) {
      //   return true;
      // }
      return false;
    } catch (e) {
      // _errorHandler.handleError(e);
      if (e is DioException) {
        if (e.response?.statusCode == 404) {
          throw Exception('Email address not found.');
        } else if (e.response?.statusCode == 429) {
          throw Exception('Too many requests. Please try again later.');
        }
      }
      throw Exception('Failed to send password reset email: ${e.toString()}');
    }
  }
}
