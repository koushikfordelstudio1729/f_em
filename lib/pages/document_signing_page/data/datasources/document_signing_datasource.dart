import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/constants/enums.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/document_preview_page/data/models/flexi_esign_response_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/document_log_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_sign_dto.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/e_signature_response.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/pdf_document_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/signing_control_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/signing_envelope_model.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/models/users_for_delegate_model.dart';

class DocumentSigningDatasource {
  final DioClient _dioClient;
  int mergedPageNo = 0;
  final ErrorHandler _errorHandler; // Inject ErrorHandler

  DocumentSigningDatasource(this._dioClient, this._errorHandler);

  Future<SigningEnvelopeModel> getDocumentToSignById(int id) async {
    try {
      final url = ApiEndpoints.getEnvelopeById.path;
      final response = await _dioClient.dio.get(
        url,
        queryParameters: {'WorkFlowId': id},
      );

      if (response.statusCode == 200 && response.data['Response'] != null) {
        mergedPageNo = response.data['Response']['MergedPages'] ?? 0;
        return SigningEnvelopeModel.fromJson(
            Map<String, dynamic>.from(response.data['Response']));
      } else {
        throw Exception('Failed to get document to sign. Please try again.');
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error during get document to sign.: $e');
    }
  }

  Future<List<SigningControlModel>> getControlsForEnvelopebyId(
      int id, int templateId) async {
    try {
      final url = ApiEndpoints.getControlsForEnvelopebyId.path;
      final response = await _dioClient.dio.get(
        url,
        queryParameters: {'WorkflowId': id, 'templateId': templateId},
      );

      if (response.statusCode == 200 && response.data['Response'] != null) {
        return (response.data['Response'] as List)
            .map((json) => SigningControlModel.fromJson(
                Map<String, dynamic>.from(json), mergedPageNo))
            .toList();
      } else {
        throw Exception('Failed to get document to sign. Please try again.');
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error during get document to sign.: $e');
    }
  }

  Future<List<PDFDocumentModel>> downloadWorkflowDocuments(int id) async {
    try {
      final url = ApiEndpoints.downloadWorkflowDocuments.path;
      final response = await _dioClient.dio.get(
        url,
        queryParameters: {'WorkFlowId': id},
      );

      if (response.statusCode == 200 && response.data['Response'] != null) {
        final responseData = response.data['Response'] as List?;
        if (responseData == null) return [];

        return responseData
            .whereType<Map<String, dynamic>>() // Filter out non-map entries
            .map((e) => PDFDocumentModel.fromJson(e))
            .toList();
      }
      return []; // Return empty list instead of throwing exception
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return []; // Return empty list instead of throwing exception
    }
  }

  Future<List<UsersForDelegateModel>> getUsersForDelegate() async {
    try {
      final url = ApiEndpoints.getUsersForDelegate.path;
      final response = await _dioClient.dio.get(url);
      if (response.statusCode == 200 &&
          response.data != null &&
          response.data['IsSuccess'] == true) {
        return (response.data['Response'] as List)
            .map((e) => UsersForDelegateModel.fromJson(e))
            .toList();
      } else {
        throw Exception((response.data['Messages'] as List)[0]);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return []; // Return empty list instead of throwing exception
    }
  }

  Future<bool> delegateWorkflow(
      int workflowId, String emailId, String name, String reason) async {
    try {
      final url = ApiEndpoints.delegateWorkflow.path;
      final response = await _dioClient.dio.post(
        url,
        data: {
          'WorkflowId': workflowId,
          'EmailId': emailId,
          'Name': name,
          'Reason': reason
        },
      );

      if (response.statusCode == 200 &&
          response.data != null &&
          response.data['IsSuccess'] == true) {
        return true;
      } else {
        throw Exception((response.data['Messages'] as List)[0]);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      rethrow;
    }
  }

  Future<bool> shareWorkflow(int workflowId, String email,
      String messageContent, bool isAttached) async {
    try {
      final url = ApiEndpoints.shareWorkflow.path;
      final response = await _dioClient.dio.post(
        url,
        data: {
          'WorkflowId': workflowId,
          'Email': email,
          'MessageContent': messageContent,
          'IsAttached': isAttached
        },
      );

      // Safely handle the response data
      if (response.statusCode == 200 &&
          response.data != null &&
          response.data['IsSuccess'] == true) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      // rethrow;
      return false;
    }
  }

  Future<void> attachDocument(String attachmentName, String base64FileData,
      String parentDocumentID) async {
    int workflowId = int.parse(parentDocumentID);
    try {
      final url = ApiEndpoints.addAttachments.path;
      final response = await _dioClient.dio.post(
        url,
        data: {
          'AttachmentName': attachmentName,
          'Base64FileData': base64FileData,
          'ParentDocumentID': workflowId,
        },
      );

      if (response.statusCode == 200 && response.data["IsSuccess"]) {
        return;
      } else {
        throw Exception('Failed to attach document. Please try again.');
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error during attach document: $e');
    }
  }

  Future<bool> declineWorkflow(int workflowId, String remarks) async {
    try {
      final url = ApiEndpoints.declineWorkflow.path;
      final response = await _dioClient.dio.post(url, data: {
        'WorkflowId': workflowId,
        'Remarks': remarks,
      });

      // Safely handle the response data
      if (response.statusCode == 200 && response.data != null) {
        final isSuccess = response.data['IsSuccess'] as bool?;
        if (isSuccess == true) {
          return true;
        }

        // Handle error messages safely
        final messages = response.data['Messages'] as List?;
        if (messages != null && messages.isNotEmpty) {
          throw Exception(messages[0].toString());
        } else {
          throw Exception('Unknown error occurred');
        }
      }

      return false;
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return false;
    }
  }

  Future<List<DocumentLogModel>> getDocLogs(
      String documentId, String year) async {
    try {
      final url = ApiEndpoints.getDocLogs.path;

      final response = await _dioClient.dio.post(
        url,
        data: {'DocumentId': documentId, 'selectedYear': year},
      );

      if (response.statusCode == 200 && response.data['Response'] != null ||
          response.data['Response'] != [] &&
              response.data['Response'] is List &&
              response.data['Response'].first is Map) {
        return (response.data['Response'].first['DocumentLogs'] as List)
            .map((json) =>
                DocumentLogModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw CustomException(message: 'Failed to get the login response');
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error during get document logs: $e');
    }
  }

  // Future<void> finishReview() async {
  //   try {
  //     final url = ApiEndpoints.finishReview.path;
  //     final response = await _dioClient.dio.post(
  //       url,
  //       data: {},
  //     );
  //     if (response.statusCode == 200 && response.data["Response"] != null) {
  //       return;
  //     } else {
  //       throw Exception('Failed to finish review. Please try again.');
  //     }
  //   } catch (e) {
  //     if (e is DioException) {
  //       _errorHandler.handleNetworkError(e);
  //     } else {
  //       _errorHandler.handleGenericError(e);
  //     }
  //     throw Exception('Error during finish review: $e');
  //   }
  // }

  Future<ESignatureResponse> eSignature(ESignDto dto) async {
    try {
      final url = ApiEndpoints.eSignature.path;

      final response = await _dioClient.dio.post(url, data: dto.toJson());

      if (response.data["IsSuccess"] == true &&
          response.data['Response'] != null &&
          response.data['Response'] != []) {
        return ESignatureResponse.fromJson(
          Map<String, dynamic>.from(response.data),
        );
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

  Future<FlexiEsignResponseModel> initiateEsignMySignature(ESignDto dto) async {
    try {
      final url = ApiEndpoints.initiateEsignMySignature.path;

      final data = dto.toJson();
      print('Data - $data');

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
}
