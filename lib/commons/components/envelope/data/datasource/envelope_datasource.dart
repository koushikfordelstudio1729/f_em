import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/document_uplaod_response.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/document_upload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/initiate_envelope_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_request_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/entities/file_data_entity.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/document_preview_page/data/models/flexi_esign_response_model.dart';
import 'package:em_signer_flutter/pages/document_preview_page/data/models/initiate_envelope_response.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_articlecodes_entities.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/e_stamping_states_entities.dart';

import '../../../../constants/api_endpoints.dart';
import 'forgot_e_signature_pin_model.dart';

class GlobalEnvelopeDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  GlobalEnvelopeDatasource(
    this._dioClient,
    this._errorHandler,
  );

  Future<bool> validateOTPForeSignaturePIN(String otp) async {
    try {
      final url = ApiEndpoints.validateOtpForESignature.path;
      final response = await _dioClient.dio.post(url, data: {"otp": otp});
      if (response.data["IsSuccess"] == true) {
        return response.data['IsSuccess'];
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } catch (e) {
      if (e is DioException) {
        final errorMessage = _errorHandler.handleNetworkError(e);
        throw CustomException(
          message: errorMessage,
          type: CustomErrorType.network,
        );
      } else {
        final errorMessage = _errorHandler.handleGenericError(e);
        throw CustomException(
          message: errorMessage,
          type: CustomErrorType.generic,
        );
      }
    }
  }

  Future<ForgotESignaturePinModel> forgotPin() async {
    try {
      final url = ApiEndpoints.forgotESignaturePin.path;

      final response = await _dioClient.dio.post(url);

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null) {
        return ForgotESignaturePinModel.fromJson(response.data);
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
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

  Future<InitiateEnvelopeResponseModel> initiateOnlineFlexiform(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos,
      {required bool saveToDrafts}) async {
    try {
      final url = ApiEndpoints.initiateEnvelope.path;

      // Serialize the data as JSON
      final data = initiateEnvelopeDtos.map((dto) => dto.toJson()).toList();
      print('EStamp API DATA: ${jsonEncode(data)}');

      final response = await _dioClient.dio.post(url, data: data);

      if (!saveToDrafts) {
        if (response.data["IsSuccess"] == true &&
            response.data['Response'] != null &&
            response.data['Response'] != []) {
          return InitiateEnvelopeResponseModel.fromJson(
              Map<String, dynamic>.from(response.data['Response']),
              true,
              Map<String, dynamic>.from(response.data));
        } else {
          throw CustomException(message: response.data['Messages'][0]);
        }
      } else {
        if (response.data["IsSuccess"] == true) {
          return InitiateEnvelopeResponseModel.fromJson(
            response.data['Response'],
            true,
            Map<String, dynamic>.from(response.data),
          );
        } else {
          throw CustomException(message: response.data['Messages'][0]);
        }
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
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

  Future<FlexiEsignResponseModel> initiateFlexiESign(
      List<InitiateEnvelopeDto> initiateEnvelopeDtos) async {
    try {
      final url = ApiEndpoints.initiateOnlineFlexiEsign.path;

      // Serialize the data as JSON
      final data = initiateEnvelopeDtos.map((dto) => dto.toJson()).toList();

      final response = await _dioClient.dio.post(url, data: data);

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return FlexiEsignResponseModel.fromJson(
            Map<String, dynamic>.from(response.data['Response']), true);
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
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

  Future<List<DocumentUplaodResponse>> uploadDocuments(
      List<DocumentUploadDto> documentUploadDtos) async {
    try {
      final url = ApiEndpoints.uploadDocument.path;

      // Serialize the data as JSON
      final data = documentUploadDtos.map((dto) => dto.toJson()).toList();

      final response = await _dioClient.dio.post(url, data: data);

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        print('Documents Uploaded : ${response.data['Response']}');
        return (response.data['Response'] as List)
            .map((e) =>
                DocumentUplaodResponse.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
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

  Future<List<FileDataModel>> getFileDataByDocumentId(int documentId) async {
    try {
      final url = ApiEndpoints.getFileDataByDocumentId.path;

      final response = await _dioClient.dio.get(
        url,
        queryParameters: {'documentId': documentId},
      );

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return (response.data['Response'] as List)
            .map((e) => FileDataModel.fromJson(e as Map<String, dynamic>))
            .toList();
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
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

  Future<List<EstampingStateEntity>> getStampStates() async {
    try {
      final url = ApiEndpoints.geteStampStates.path;

      final response = await _dioClient.dio.get(url);

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return (response.data['Response'] as List)
            .map((e) => EstampingStateEntity.fromJson(e))
            .toList();
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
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

  Future<List<ArticleEntity>> getArticleCodesByState(String stateCode) async {
    try {
      final url = ApiEndpoints.getArticleCodes.path;

      final response = await _dioClient.dio.post(
        url,
        data: {'StateCode': stateCode},
      );

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return (response.data['Response'] as List)
            .map((e) => ArticleEntity.fromJson(e))
            .toList();
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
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

  Future<String> mergeDocuments(
      MergeDocumentRequestDto mergeDocumentDto) async {
    try {
      final url = ApiEndpoints.mergeDocuments.path;

      final response = await _dioClient.dio.post(
        url,
        data: mergeDocumentDto.toJson(),
      );

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null) {
        return (response.data['Response'] as String);
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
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

  Future<bool> setESignaturePin(String pin) async {
    try {
      final url = ApiEndpoints.setESignaturePin.path;

      final response = await _dioClient.dio.post(url, data: {"eSignPin": pin});

      if (response.data["IsSuccess"] == true) {
        return true;
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final errorMessage = _errorHandler.handleNetworkError(e);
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
