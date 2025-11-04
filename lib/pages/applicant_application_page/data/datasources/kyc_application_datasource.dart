import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';

import '../models/kyc_application_model.dart';

class KycApplicationDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  KycApplicationDatasource(
    this._dioClient,
    this._errorHandler,
  );

  // Method to handle login and map response to TokenModel
  Future<KycApplicationModel> verifyESign() async {
    final url = ApiEndpoints.verifyESign.path;

    try {
      final response = await _dioClient.dio.post(url);

      if (response.statusCode == 200 && response.data['Response'] != null) {
        return KycApplicationModel.fromJson(response.data);
      } else {
        throw Exception('Failed to change password. Please try again.');
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error during password change.');
    }
  }

}
