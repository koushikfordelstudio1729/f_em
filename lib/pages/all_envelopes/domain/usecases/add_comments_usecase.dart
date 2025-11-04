import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/comments_repository.dart';

class AddCommentsUsecase {
  final CommentsRepository _commentsRepository;
  
  AddCommentsUsecase(this._commentsRepository);

  Future<CommonResponseEntity> call(int documentId,String comment)
  {
   final result =_commentsRepository.addComments(documentId: documentId.toString(),comment: comment);
   return result;
  }
}