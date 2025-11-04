import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/comments_entity.dart';

class AllDocumentsCommentsEntity {
  final String? documentId;
  final String? documentName;
  final List<CommentsEntity> comments;

  AllDocumentsCommentsEntity({required this.documentId, required this.documentName, required this.comments});
  
}