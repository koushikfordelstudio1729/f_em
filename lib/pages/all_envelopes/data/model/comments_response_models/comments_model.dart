import 'package:em_signer_flutter/commons/utils/utils.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/comments_entity.dart';

class CommentsModel {
  final String? userName;
  final String? comment;
  final String? emailId;
  final String? subscriberId;
  final String? commentTime;
  final String? commentId;
  final bool? isReviewerComment;

  CommentsModel({required this.userName, this.comment, required this.emailId, required this.subscriberId, required this.commentTime, required this.commentId, required this.isReviewerComment});

  //toJson
  Map<String,dynamic> toJson()
  {
    return{
      'userName':userName,
      'comment':comment,
      'emailId':emailId,
      'subscriberId':subscriberId,
      'commentTime':commentTime,
      'commentId':commentId,
      'isReviewerComment':isReviewerComment
    };
  }

  //from Json
  factory CommentsModel.fromJson(Map<String,dynamic> json)
  {
    
      return CommentsModel(
        userName: Utils.getValue<String>(json, 'userName'),
        comment: Utils.getValue<String>(json, 'comment'),
        emailId: Utils.getValue<String>(json, 'emailId'),
        subscriberId: Utils.getValue<String>(json, 'subscriberId'),
        commentTime: Utils.getValue<String>(json, 'commentTime'), 
        commentId: Utils.getValue<String>(json, 'commentId'),
        isReviewerComment: Utils.getValue<bool>(json, 'isReviewerComment'),
        );
  }
  CommentsEntity toEntity()
  {
    return CommentsEntity(comment: comment, emailId: emailId, subscriberId: subscriberId, commentTime: commentTime, commentId: commentId, isReviewerComment: isReviewerComment, userName: userName);
  }

}