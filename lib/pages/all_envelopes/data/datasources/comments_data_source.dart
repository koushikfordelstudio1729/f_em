import 'package:em_signer_flutter/commons/constants/api_endpoints.dart';
import 'package:em_signer_flutter/commons/data/models/common_response.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/dio_client.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/comments_response_models/comments_respones_model.dart';

class CommentsDataSource {
  final DioClient _dioClient;
  final ErrorHandler _errorHandler;
  CommentsDataSource( this._dioClient, this._errorHandler);

  Future<List<CommentsResponesModel>> getCommentsApi(int documentId) async {
       final url = ApiEndpoints.getWorkflowComments.path;
       final response = await _dioClient.dio.get(url, queryParameters: {'documentId': documentId,});
        if (response.statusCode == 200 && response.data['Response'] != null) {
        return (response.data['Response'] as List)
            .map((e) => CommentsResponesModel.fromJson(e))
            .toList();
      } else {
        return [];
      }
   
  }
  Future<CommonResponse> addCommentsApi(String documentId,String comment) async {
       final url = ApiEndpoints.addWorkflowComments.path;
       final response = await _dioClient.dio.post(url, data: {'documentId': documentId.toString(),'comment':comment,});
        if(response.data['IsSuccess'] == true && response.data['Response'] != null && response.data['Response'] !=[]){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
   
  }

  Future<CommonResponse>  deleteCommentsApi(String commentId) async {
      final url = ApiEndpoints.deleteWorkflowComments.path;
       final response = await _dioClient.dio.post(url, data: {'CommentID': int.parse(commentId),});
        if(response.data['IsSuccess'] == true && response.data['Response'] != null && response.data['Response'] !=[]){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }

   }


 Future<CommonResponse> updateCommentsApi(String commentId, String comment) async
 {
    final url = ApiEndpoints.updateWorkflowComments.path;
       final response = await _dioClient.dio.post(url, data: {'CommentID': commentId,'Comment':comment});
        if(response.data['IsSuccess'] == true && response.data['Response'] != null && response.data['Response'] !=[]){
        return CommonResponse.fromJson(response.data);
      }else{
        return CommonResponse.fromJson(response.data);
      }
 }


}