import 'package:em_signer_flutter/pages/all_envelopes/app/providers/comments_page_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/comments_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CommentsPageState {
  final bool isLoading;
  final int? doucmentId;
  final String? subscriberId;
  List<CommentsEntity> listOfComments;
     final String? replyName;

  CommentsPageState({
    this.doucmentId,
    this.subscriberId,
    this.isLoading = true,
    this.replyName = '',
    this.listOfComments = const [],
  });
  // Computed property for `isEmpty`.
  bool get isEmpty => listOfComments.isEmpty;

  CommentsPageState copyWith({
      bool? isLoading,
     int? doucmentId,
     String? subscriberId,
     String? replyName,
     List<CommentsEntity>? listOfCommenst,
  }){
    return CommentsPageState(
     
      subscriberId: subscriberId??this.subscriberId,
      isLoading: isLoading ?? this.isLoading,
      listOfComments: listOfCommenst ?? this.listOfComments,
      doucmentId: doucmentId??this.doucmentId,
      replyName: replyName??this.replyName
    );
  }

  void clearState(WidgetRef ref) {
    ref.invalidate(commentsPageProvider);
  }

  

}