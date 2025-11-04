import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';

import '../../../../commons/utils/services/dio_client.dart';
import '../model/bulk_init_esign_response.dart';

class BulkActionDataSource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  BulkActionDataSource(this._dioClient, this._errorHandler);

  Future<BulkInitEsignResponse> bulkInitiateeSignMySignature(
      List<Map<String, dynamic>> workflowDetails) async {
    try {
      final url = ApiEndpoints.bulkInitiateeSignMySignature.path;
      print('BulkInitEsign: ${jsonEncode(workflowDetails)}');
      final response = await _dioClient.dio.post(url,
          data: {'EsignVersion': 3, 'WorkflowDetails': workflowDetails});
      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'].isNotEmpty) {
        return BulkInitEsignResponse.fromJson(response.data);
      } else {
        return BulkInitEsignResponse.fromJson(response.data);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception(
          'Error while performing BulkIniteSign from My signatures. $e');
    }
  }
}
