import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';

import '../model/darfts_document_details_model.dart';
import '../model/document_details_response.dart';

class DocumentViewerDataSource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  DocumentViewerDataSource(this._dioClient, this._errorHandler);

  // Future<DocumentDetailsResponse> getDocumentDetails(int workflowId) async{

  // }

  Future<DarftsDocumentDetailsModel> getDocumentDetails(int workflowId) async {
    try {
      final String url = ApiEndpoints.getFileData.path;

      
      final response = await _dioClient.dio
          .get(url, queryParameters: {'documentId': workflowId});

      if (response.data['IsSuccess'] == true) {
        return DarftsDocumentDetailsModel.fromJson(response.data);
      } else {
        return DarftsDocumentDetailsModel.fromJson(response.data);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while getting document details $e');
    }
  }
  Future<DocumentDetailsResponse> getEnvelopeDetails(int workflowId) async {
    try {
      final String url = ApiEndpoints.mobDownloadWorkflowDocuments.path;

      
      final response = await _dioClient.dio
          .get(url, queryParameters: {'WorkflowId': workflowId});

      if (response.data['IsSuccess'] == true) {
        return DocumentDetailsResponse.fromJson(response.data);
      } else {
        return DocumentDetailsResponse.fromJson(response.data);
      }
    } catch (e) {
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while getting document details $e');
    }
  }
}
