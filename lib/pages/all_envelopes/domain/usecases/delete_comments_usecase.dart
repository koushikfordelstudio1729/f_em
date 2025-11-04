
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/comments_repository.dart';

class DeleteCommentsUsecase {
  final CommentsRepository _commentsRepository;
  
  DeleteCommentsUsecase(this._commentsRepository);

  Future<CommonResponseEntity> call(String commentId)
  {
   final result =_commentsRepository.deleteComments(commentId: commentId);
   return result;
  }
}