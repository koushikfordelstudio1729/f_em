import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/all_documents_comments_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/comments_repository.dart';

class CommentsUsecase {
  final CommentsRepository _commentsRepository;
  
  CommentsUsecase(this._commentsRepository);

  Future<List<AllDocumentsCommentsEntity>> call(int documentId)
  {
   final result =_commentsRepository.getComments(documentId);
   return result;
  }
  
}