import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/model/comments_response_models/comments_model.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/all_documents_comments_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/comments_entity.dart';

class CommentsResponesModel {
  final String? documentId;
  final String? documentName;
  final List<CommentsModel>? commentsList;

  CommentsResponesModel({required this.documentId, required this.documentName, required this.commentsList});

   //toJson
  Map<String,dynamic> toJson()
  {
    return{
      'documentId':documentId,
      'documentName':documentName,
      'commentsList':commentsList,
    };
  }

  //from Json
  factory CommentsResponesModel.fromJson(Map<String,dynamic> json)
  {
    final commentsJson = json['Comments'] as List<dynamic >;
    final comments = commentsJson.map((json) => CommentsModel.fromJson(json)).toList();
      return CommentsResponesModel(
        documentId: Utils.getValue<String>(json, 'documentId'),
        documentName: Utils.getValue<String>(json, 'documentName'),
        commentsList: comments,
        
        );
  }

AllDocumentsCommentsEntity  toEntity()
{
  return AllDocumentsCommentsEntity(documentId: documentId, documentName: documentName, comments: commentsList!.map((e)=>e.toEntity()).toList());
}


}