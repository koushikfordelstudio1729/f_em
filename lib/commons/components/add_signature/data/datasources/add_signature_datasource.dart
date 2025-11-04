import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/components/add_signature/data/models/v3_otp_response_model.dart';
import 'package:em_signer_flutter/commons/components/add_signature/data/models/get_esign_status_response_model.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/models/perform_esign_v3_dto.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';

class AddSignatureDatasource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  AddSignatureDatasource(this._dioClient, this._errorHandler);

  Future<V3OtpResponseModel> getOtpForResign(
      String signerId, String txnid, String rescode) async {
    final url = ApiEndpoints.getOtpForResign.path;

    try {
      final response = await _dioClient.dio.get(url, queryParameters: {
        'SignerId': signerId,
        'txnid': txnid,
        'rescode': rescode,
      });

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return V3OtpResponseModel.fromJson(
            Map<String, dynamic>.from(response.data));
      } else {
        throw Exception(response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        type: CustomErrorType.network,
        message: message,
      );
    } catch (e) {
      final message = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<bool> performEsignV3(PerformEsignV3Dto dto) async {
    final url = ApiEndpoints.mobPerformEsignV3.path;
    final data = dto.toJson();
    try {
      final response = await _dioClient.dio.post(url, data: data);

      if (response.data["IsSuccess"] == true &&
          response.data["Messages"][0]
              .toString()
              .toLowerCase()
              .contains("successfully")) {
        return true;
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      final message = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<GetEsignStatusResponseModel> getEsignStatusForV2(
      String transactionNumber) async {
    final url = ApiEndpoints.getESignStatusForV2.path;
    try {
      final response = await _dioClient.dio.get(url, queryParameters: {
        "TransactionId": transactionNumber,
      });

      if (response.data["IsSuccess"] == true) {
        return GetEsignStatusResponseModel.fromJson(
          response.data,
        );
      } else {
        throw CustomException(message: response.data['Messages'][0]);
      }
    } on DioException catch (e) {
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      final message = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.generic,
      );
    }
  }

  Future<List<String>> getMyLatestSignatures() async {
    final url = ApiEndpoints.mobGetLatestSignature.path;
    try {
      final response = await _dioClient.dio.get(url);

      if (response.data["IsSuccess"] == true) {
        return (response.data['Response'] as List)
            .map((sig) => sig != null ? sig.toString() : '')
            .toList();
      } else {
        return [];
      }
    } on DioException catch (e) {
      final message = _errorHandler.handleNetworkError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.network,
      );
    } catch (e) {
      final message = _errorHandler.handleGenericError(e);
      throw CustomException(
        message: message,
        type: CustomErrorType.generic,
      );
    }
  }
}
