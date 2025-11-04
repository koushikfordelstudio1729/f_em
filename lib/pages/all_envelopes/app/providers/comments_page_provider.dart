import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/download_workflow_documents_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/comments_page_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/comments_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/datasources/comments_data_source.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/repositories/comments_respository_impl.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/add_comments_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/comments_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/delete_comments_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/update_comments_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final commentsPageProvider =
    StateNotifierProvider<CommentsPageViewmodel, CommentsPageState>((ref) {
  final int documentId = ref.read(documentIdProvider);
  final int workFlowId = ref.read(workflowIdProvider);
  final usecaseProvider = ref.read(commentsPageUsecaseProvider);
  final addCommentUsecaseProvider = ref.read(addCommentsUsecaseProvider);
  final documentIdUsecaseProvider = ref.read(documentIdsProvider);
  final deleteCommentUsecaseProvider = ref.read(deleteCommentsUsecaseProvider);
  final updateCommentUsecaseProvider = ref.read(updateCommentsUsecaseProvider);
  final homepageState = ref.read(authProvider);
  return CommentsPageViewmodel(
      usecaseProvider,
      documentIdUsecaseProvider,
      addCommentUsecaseProvider,
      deleteCommentUsecaseProvider,
      updateCommentUsecaseProvider,
      workFlowId,
      documentId,
      homepageState.user?.subscriberId.toString() ?? '');
});

final commentsPageDatasoruceProvider = Provider((ref) {
  final errorHandler = ref.read(errorHandlerProvider);
  final dioClient = ref.read(dioClientProvider);
  return CommentsDataSource(dioClient, errorHandler);
});
final commentsPageRepositoryProvider = Provider((ref) {
  return CommentsRespositoryImpl(ref.read(commentsPageDatasoruceProvider));
});

final commentsPageUsecaseProvider = Provider((ref) {
  return CommentsUsecase(ref.read(commentsPageRepositoryProvider));
});

final addCommentsUsecaseProvider = Provider((ref) {
  return AddCommentsUsecase(ref.read(commentsPageRepositoryProvider));
});
final deleteCommentsUsecaseProvider = Provider((ref) {
  return DeleteCommentsUsecase(ref.read(commentsPageRepositoryProvider));
});

final updateCommentsUsecaseProvider = Provider((ref) {
  return UpdateCommentsUsecase(ref.read(commentsPageRepositoryProvider));
});
final documentIdProvider = StateProvider<int>((ref) => 0);
final editCommentIndex = StateProvider<int>((ref) => 0);
