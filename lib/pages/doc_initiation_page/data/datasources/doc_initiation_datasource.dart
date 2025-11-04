import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/data/models/data_region_model.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/data/models/signer_model.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/entities/participant_entity.dart';

class DocInitiationDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler; // Inject ErrorHandler

  DocInitiationDatasource(this._dioClient, this._errorHandler);

  Future<List<DataRegionModel>> getDataRegions(String? email) async {
    try {
      final response = await _dioClient.dio
          .get(ApiEndpoints.regionUrl.path, queryParameters: {
        'email': email ?? '',
      });

      if (response.statusCode == 200 && response.data['Response'] != null ||
          response.data['Response'] != []) {
        return (response.data['Response'] as List)
            .map((e) => DataRegionModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception('Failed to get data regions. Please try again.');
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error during get data regions.');
    }
  }

  Future<List<SignerModel>> getAllSignersForSign() async {
    final url = ApiEndpoints.getAllSignersForSign.path;
    try {
      final response = await _dioClient.dio.get(url);
      if (response.statusCode == 200 && response.data['Response'] != null ||
          response.data['Response'] != [] &&
              response.data['Response'] is List) {
        return (response.data['Response'] as List)
            .map((json) => SignerModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw CustomException(message: 'Failed to get the login response');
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

  Future<bool> addExternalParticipant(ParticipantEntity participant) async {
    final url = ApiEndpoints.addExternalParticipant.path;
    try {
      final response = await _dioClient.dio.post(url, data: {
        "AlternativeEmail": "",
        "ContactNumber": "",
        "DOB": "",
        "Email": participant.email,
        "GenderId": 0,
        "Name": participant.name,
        "IdentificationNumber": "",
        "Organization": "",
        "PAN": ""
      });

      if (response.statusCode == 200 && response.data['IsSuccess'] == true) {
        return true;
      } else if (response.data['Messages'] is List &&
          (response.data['Messages'] as List).first ==
              "You are trying to enter an EmailId that already exists. Please try a different EmailId") {
        throw CustomException(
          message: 'Adhoc user already exists',
          type: CustomErrorType.generic,
        );
      } else {
        throw CustomException(
          message: 'Error adding external participant',
          type: CustomErrorType.generic,
        );
      }
    } catch (e) {
      final errorMessage = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: errorMessage,
        type: CustomErrorType.generic,
      );
    }
  }
}
