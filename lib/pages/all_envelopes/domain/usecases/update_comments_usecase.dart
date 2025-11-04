import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/comments_repository.dart';

class UpdateCommentsUsecase {
  final CommentsRepository _commentsRepository;
  
  UpdateCommentsUsecase(this._commentsRepository);

  Future<CommonResponseEntity> call(String commentId,String comment)
  {
   final result =_commentsRepository.updateComment(commentId,comment);
   return result;
  }
}