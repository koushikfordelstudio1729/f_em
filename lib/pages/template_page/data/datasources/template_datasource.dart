import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/document_preview_page/data/models/initiate_envelope_response.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/flexiform_control_details_model.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/flexiform_template_data_model.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_flexiform_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/initiate_form_template_dto.dart';
import 'package:em_signer_flutter/pages/template_page/data/models/template_model.dart';

class TemplateDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  TemplateDatasource(
    this._dioClient,
    this._errorHandler,
  );

  Future<List<TemplateModel>> getTemplates(bool isLinkenvelope) async {
    try {
      String url;
      if (!isLinkenvelope) {
        url = ApiEndpoints.listTemplates.path;
      } else {
        url = ApiEndpoints.listTemplatesForLinkEnvelope.path;
      }

      final response = await _dioClient.dio.get(url);

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return (response.data['Response'] as List)
            .map((json) => TemplateModel.fromJson(json))
            .toList();
      } else {
        // throw Exception(response.data['Messages'][0]);
        return [];
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return [];
    }
  }

  Future<List<FlexiformTemplateDataModel>> getFlexiformTemplateDetailsById(
      int templateId) async {
    try {
      final url = ApiEndpoints.flexiformTemplateDetailsById.path;

      final response = await _dioClient.dio.get(
        url,
        queryParameters: {
          'categoryId': templateId,
        },
      );

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null) {
        return (response.data['Response'] as List)
            .map((e) => FlexiformTemplateDataModel.fromJson(e))
            .toList();
      } else {
        throw Exception(response.data['Messages'][0]);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception(e.toString());
    }
  }

  Future<FlexiformControlDetailsModel> getFlexiFormControlDetailsById(
    int templateId,
    int pfDocumentId,
  ) async {
    try {
      final url = ApiEndpoints.flexiformControlDetailsForTemplateById.path;

      final response = await _dioClient.dio.get(
        url,
        queryParameters: {
          'pfdocumentId': pfDocumentId,
          'templateId': templateId,
        },
      );

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return FlexiformControlDetailsModel.fromJson(
          Map<String, dynamic>.from(response.data['Response']),
        );
      } else {
        throw Exception(response.data['Messages'][0]);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception(e.toString());
    }
  }

  Future<InitiateEnvelopeResponseModel> initiatePFWorkflow(
      InitiateFlexiformTemplateDto dto) async {
    try {
      final url = ApiEndpoints.mobInitiatePFWorkflow.path;

      final data = dto.toJson();

      final response = await _dioClient.dio.post(
        url,
        data: data,
      );

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return InitiateEnvelopeResponseModel.fromJson(
          Map<String, dynamic>.from(response.data['Response']),
          true,
          Map<String, dynamic>.from(response.data),
        );
      } else {
        throw Exception(response.data['Messages'][0]);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception(e.toString());
    }
  }

  Future<InitiateEnvelopeResponseModel> initiateWorkflow(
      InitiateFormTemplateDto dto) async {
    try {
      final url = ApiEndpoints.mobInitiateWorkflow.path;

      final data = dto.toJson();

      final response = await _dioClient.dio.post(
        url,
        data: data,
      );

      if (response.data['IsSuccess'] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return InitiateEnvelopeResponseModel.fromJson(
          Map<String, dynamic>.from(response.data['Response']),
          true,
          Map<String, dynamic>.from(response.data),
        );
      } else {
        throw Exception(response.data['Messages'][0]);
      }
    } catch (e) {
      if (e is DioException) {
        throw CustomException(message: _errorHandler.handleNetworkError(e));
      } else {
        throw CustomException(message: _errorHandler.handleGenericError(e));
      }
    }
  }
}
