import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';

class EnvelopeDataSource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  EnvelopeDataSource(this._dioClient, this._errorHandler);

  Future<int> getCountbyItsStatus(String status, String selectedYear) async {
    try {
      final url = ApiEndpoints.getDashboardSummayUrl.path;
      if (selectedYear == null || selectedYear.isEmpty) {
        selectedYear = DateTime.now().year.toString();
      }
      print('Document summary status is $status');

      final response = await _dioClient.dio.get(url,
          queryParameters: {'status': status, 'selectedYear': selectedYear});

      if (response.statusCode == 200 && response.data['Response'] != null ||
          response.data['Response'] != []) {
        return response.data['Response'];
      } else {
        throw Exception(
            'Failed to get the dashboard summary count for $status');
      }
    } catch (e) {
      if (e is DioException) {
        print('Failed to get the status for $status');
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
        print('Failed to get the status for $status');
      }
      throw Exception(
          'Error while getting dashboard summary for $status is $e');
    }
  }
}
