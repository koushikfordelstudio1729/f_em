import 'package:dio/dio.dart';
import 'package:em_signer_flutter/commons/data/models/common_response.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/customlist_statuses_response.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/document_ids_root_model.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/download_workflow_documents_model.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/remarks_respose_model.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/signing_order_response_model.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/custom_list_statuses_entity.dart';

import '../../../../commons/constants/api_endpoints.dart';
import '../model/envelope_details_root_response.dart';
import '../model/attachment_response.dart';
import '../model/certificate_details_model.dart';
import '../model/common_validation_root.dart';
import '../model/delete_attachment_response.dart';
import '../model/post_attachment_response.dart';
import '../model/remarks_root.dart';

class OtherActionsDataSource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;

  OtherActionsDataSource(this._dioClient, this._errorHandler);

  
  Future<CommonResponse> shareEnvelope(int workFlowId, String emailids, String? share_message, bool isAttachmentsincluded) async{
    try{
      final url = ApiEndpoints.shareEnvelopeUrl.path;
      final response = await _dioClient.dio.post(url, data:{'WorkflowId': workFlowId, 'Email': emailids, 'MessageContent': share_message ?? '', 'IsAttached': isAttachmentsincluded});
      if(response.data['IsSuccess'] == true && response.data['Response'] != null){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
    }
    catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while sharing the envelope. $e');
    }
  }

  Future<DeleteAttachmentModel> deleteAttachment(int documentId) async{
    try{

      final url = ApiEndpoints.deleteAttachment.path;
      final response = await _dioClient.dio.post(url, data: {'DocumentId': documentId});
      if(response.data['IsSuccess'] == true){
        return DeleteAttachmentModel.fromJson(response.data);
      }else{
        return DeleteAttachmentModel.fromJson(response.data);
      }
    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while deleting the attachment. $e');
    }
  }
  Future<CommonResponse> updateStatus(int workflowId, int statusId) async{
    try{
      final url = ApiEndpoints.updateStatus.path;
      final response = await _dioClient.dio.post(url, data: {'WorkflowId': workflowId, 'StatusId': statusId.toString()});
      if(response.data['IsSuccess'] == true){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
    }catch(e){
        if(e is DioException){
          _errorHandler.handleNetworkError(e);
        }else{
          _errorHandler.handleGenericError(e);
        }
        throw Exception('Error while saving statuses $e');
    }
  }
  Future<CustomlistStatusesResponse> getcustomliststatuses() async{
    try{
      final url = ApiEndpoints.listCustomStatuses.path;
      final response = await _dioClient.dio.get(url, queryParameters: {});
      if(response.data['IsSuccess'] == true && response.data['Response'] != null){
        return CustomlistStatusesResponse.fromJson(response.data);
      }else{
        return CustomlistStatusesResponse.fromJson(response.data);
      }
    }
    catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while fetching custom statuses. $e');
    }
  }

  Future<CertificateDetailsModel> getCertificateDetails(int documentId) async{
    try{
      final url = ApiEndpoints.certificateDetails.path;
      final response = await _dioClient.dio.get(url, queryParameters: {'DocumentId': documentId});

      if(response.data['IsSuccess'] == true && response.data['Response'] != null){
        return CertificateDetailsModel.fromJson(response.data);
      }else{
        return CertificateDetailsModel.fromJson(response.data);
      }
    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while getting certificate. $e ');
    }
  }

  Future<PostAttachmentResponse> postAttachment(String base64FileData, String fileName, int workflowId) async{
    try{
      final url = ApiEndpoints.addAttachments.path;
      final response = await _dioClient.dio.post(url, data: {'AttachmentName': fileName, 'Base64FileData': base64FileData, 'ParentDocumentID': workflowId});

      if(response.data['IsSuccess'] == true){
        return PostAttachmentResponse.fromJson(response.data);
      }else{
        return PostAttachmentResponse.fromJson(response.data);
      }
    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while posting the attachment to server. $e ');
    }
  }

  Future<CommonResponse> declineEnvelope(String workFlowId, String comment) async{
    try{
      final url = ApiEndpoints.declineEnvelopeUrl.path;
      final response = await _dioClient.dio.post(url, data: {'WorkflowId': workFlowId, 'Remarks': comment});

      if(response.data['IsSuccess'] == true){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
    }
    catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while declining the envelope. $e ');
    }
  }

  Future<AttachmentResponse> getAllAttachments(int workflowId) async{
    try{
      final url = ApiEndpoints.workflowAttachments.path;
      final response = await _dioClient.dio.get(url, queryParameters: {'workflowid': workflowId});

      if(response.data['IsSuccess'] == true && response.data['Response'] != null){
        return AttachmentResponse.fromJson(response.data);
      }else{
        return AttachmentResponse.fromJson(response.data);
      }
    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while getting attachments. $e ');
    }
  }

  Future<DocumentIdsRootModel> getDocumentIds(String workFlowId) async{
    try{
      final url = ApiEndpoints.getDocumentIds.path;
      final response = await _dioClient.dio.get(url, queryParameters:{'WorkflowId': workFlowId} );
      if(response.data['IsSuccess'] == true && response.data['Response'] != null){
        return DocumentIdsRootModel.fromJson(response.data);
      }else{
        return DocumentIdsRootModel.fromJson(response.data);
      }

    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while retriving documentIds. $e');
    }
  }

  Future<CommonResponse> deleteEnvelope(int workflowId) async{
    try{
      final url = ApiEndpoints.deleteDocument.path;

      final response = await _dioClient.dio.post(url, data:{'WorkflowId': workflowId});

      if(response.data['IsSuccess'] == true && response.data['Response'] != null){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
      
    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while deleting the envelope');
    }
  }

  Future<CommonResponse> recallDocument(int workflowId, String recalledMessage) async{
    try{
      final url = ApiEndpoints.recallDocumentUrl.path;

      final response = await _dioClient.dio.post(url, data:{'WorkflowId': workflowId, 'Remarks': recalledMessage});
      if(response.data['IsSuccess'] == true && response.data['Response'] != null && response.data['Response'] !=[]){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while recalling envelope. $e');
    }

  }

  Future<EnvelopeDetailsRootResponse> getEnvelopeDetails(int workFlowId, String status) async{
    try{
      String url = ApiEndpoints.envelopeDetails.path;
      final response = await _dioClient.dio.post(url, data:{'Workflowid': workFlowId, 'Status' :status});

      if(response.data['IsSuccess'] == true && response.data['Response'] != null){
        return EnvelopeDetailsRootResponse.fromJson(response.data);
      }else{
        return EnvelopeDetailsRootResponse.fromJson(response.data);
      }
      
    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while getting envelope details');
    }  }
  Future<RemarksRoot> getRemarks(int workFlowId, String status) async{
    try{
      String url ;
      if(status == 'Recalled'){
        url = ApiEndpoints.recalledRemarks.path;
      }else{
        url = ApiEndpoints.declinedRemarks.path;
      }
      final response = await _dioClient.dio.get(url, queryParameters:{'WorkflowId': workFlowId});
      if(response.statusCode == 200 ){
        return RemarksRoot.fromJson(response.data);
      }else{
        return RemarksRoot.fromJson(response.data);
      }
    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while calling${status} remarks. $e');
    }
  }
  Future<CommonValidationRoot> validationReport(String documentId) async{
    try{
      String url = ApiEndpoints.validationReport.path;
      final response = await _dioClient.dio.post(url, data: {'DocumentId': documentId});
      if(response.statusCode == 200 ){
        return CommonValidationRoot.fromJson(response.data);
      }else{
        return CommonValidationRoot.fromJson(response.data);
      }
      
    }catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while calling Validation report. $e');
    }

  }
  Future<CommonResponse> inactiveDocument(int documentId) async{
    try{
      final url = ApiEndpoints.inactiveEnvelope.path;
      final response = await _dioClient.dio.get(url, queryParameters: {'WorkflowId': documentId, 'Status': 'draft'});
      if(response.statusCode == 200){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
    }
    catch(e){
      if(e  is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while inactiving envelope. $e');
    }
  }
  Future<CommonResponse> inactiveEnvelope(int workFlowId, String status, int documentId) async{
    try{
      final url = ApiEndpoints.inactiveEnvelope.path;
    final response = await _dioClient.dio.get(url, queryParameters: {'WorkflowId': workFlowId, 'Status': 'pending'});
      if(response.statusCode == 200){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
    }
    catch(e){
      if( e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while inactiving envelope. $e');
      
    }
    
  }
  Future<CommonResponse> sendReminderEnvelope(int workFlowId) async{
    try{
      final url = ApiEndpoints.sendReminderUrl.path;
      final response = await _dioClient.dio.get(url, queryParameters: {'workflowid': workFlowId});
      if(response.statusCode == 200){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
    }
    catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while sending reminder. $e');
    }
  }
   Future<SigningOrderResponseModel> getSigningOrder(int workFlowId) async{
    try{
      final url = ApiEndpoints.getWorkFlowInfo.path;
      final response = await _dioClient.dio.get(url, queryParameters: {'workflowid': workFlowId});
      if(response.statusCode == 200){
        return SigningOrderResponseModel.fromJson(response.data);
      }else{
        return SigningOrderResponseModel.fromJson(response.data);
      }
    }
    catch(e){
      if(e is DioException){
        _errorHandler.handleNetworkError(e);
      }else{
        _errorHandler.handleGenericError(e);
      }
      throw Exception('Error while sending reminder. $e');
    }
  }
Future<List<DownloadWorkflowDocumentsModel>> downloadWorkflowDocuments(int workFlowId) async 
  {
     try{
    final url = ApiEndpoints.mobDownloadWorkflowDocuments.path;
    final response = await _dioClient.dio.get(url,queryParameters: {
                  'WorkFlowId':workFlowId
                  }
                  );
      if(response.data['IsSuccess'] == true && response.data['Response']!= null && response.data['Response'] != []){
        return (response.data['Response'] as List)
            .map((e) => DownloadWorkflowDocumentsModel.fromJson(e))
            .toList();

      }else{
        return [];
      } 
      }catch(e){
      if (e is DioException) {
        _errorHandler.handleNetworkError(e);
      } else {
        _errorHandler.handleGenericError(e);
      }
      return [];
    }   

  }
}