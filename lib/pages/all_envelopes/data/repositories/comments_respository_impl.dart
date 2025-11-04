import 'package:em_signer_flutter/pages/all_envelopes/data/datasources/comments_data_source.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/all_documents_comments_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/comments_repository.dart';

class CommentsRespositoryImpl extends CommentsRepository {
  final CommentsDataSource _dataSource;

  CommentsRespositoryImpl( this._dataSource) ;
  
  @override
  Future<List<AllDocumentsCommentsEntity>> getComments(int documentId) async {
    
   final result =await _dataSource.getCommentsApi(documentId);
   return result.map((e)=>e.toEntity()).toList();
  }
  
 
  
  @override
  Future<CommonResponseEntity> addComments({required String documentId, required String comment}) async {
    final addCommentsRespone = await _dataSource.addCommentsApi(documentId,comment);
    return addCommentsRespone.toEntity();

    
  }
  
  @override
  Future<CommonResponseEntity> updateComment(String commentId, String comment) async {
     final updateCommentsRespone = await _dataSource.updateCommentsApi(commentId,comment);
    return updateCommentsRespone.toEntity();

  }
  
  @override
  Future<CommonResponseEntity> deleteComments({required String commentId}) async {
    final deleteCommentsRespone = await _dataSource.deleteCommentsApi(commentId);
    return deleteCommentsRespone.toEntity();
  }

}