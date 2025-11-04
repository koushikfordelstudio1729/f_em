import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';

class EnvelopeDetailsDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  EnvelopeDetailsDatasource(
    this._dioClient,
    this._errorHandler,
  );

  Future<bool> getReferenceNumberExists(String referenceNumber) async {
    try {
      final url = ApiEndpoints.checkReferenceNoExists.path;

      final response = await _dioClient.dio.get(
        url,
        queryParameters: {
          'ReferenceNo': referenceNumber,
        },
        options: Options(
          sendTimeout: const Duration(seconds: 30),
          receiveTimeout: const Duration(seconds: 30),
        ),
      );

      if (response.data['IsSuccess']) {
        return false;
      } else {
        return true;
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
}
