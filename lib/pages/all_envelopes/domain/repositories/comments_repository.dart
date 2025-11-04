import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/all_documents_comments_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';

abstract class CommentsRepository {

  Future<List<AllDocumentsCommentsEntity>> getComments(int documentId);
  Future<CommonResponseEntity> updateComment(String commentId, String comment);
  Future<CommonResponseEntity> addComments({required String documentId, required String comment});
  Future<CommonResponseEntity> deleteComments({required String commentId});
}