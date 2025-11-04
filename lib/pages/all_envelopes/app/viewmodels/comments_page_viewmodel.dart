import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/comments_page_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/all_documents_comments_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/comments_entities/comments_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_ids_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/add_comments_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/comments_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/delete_comments_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_documentids_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/update_comments_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class CommentsPageViewmodel extends StateNotifier<CommentsPageState>{
  final CommentsUsecase commentsUsecase;
  final AddCommentsUsecase addCommentsUsecase;
  final GetDocumentidsUsecase getDocumentidsUsecase;
  final DeleteCommentsUsecase deleteCommentsUsecase;
  final UpdateCommentsUsecase updateCommentsUsecase;
  final int? documentId;
  final int? workFlowId;
  final String? subscriberId;
  CommentsPageViewmodel(this.commentsUsecase,this.getDocumentidsUsecase,this.addCommentsUsecase,this.deleteCommentsUsecase,this.updateCommentsUsecase,this.workFlowId,this.documentId,this.subscriberId):super(CommentsPageState())
  {
   state = state.copyWith(subscriberId: subscriberId);
    getDocumentId(workFlowId??0);

  }


  Future<void>  initFetchComments() async
  {

    state =state.copyWith(isLoading: true,);
    
    final commentsRespone = await commentsUsecase.call(state.doucmentId??0);
    AllDocumentsCommentsEntity comments ;
    if(commentsRespone.isNotEmpty)
    {
      comments = commentsRespone[0];
      state =state.copyWith(isLoading: false,listOfCommenst: comments.comments);
    }
    else{
     
      state =state.copyWith(isLoading: false,listOfCommenst: []);
    }
   
    
  }

  List<CommentsEntity> getCommentsList()
  {
    return state.listOfComments;
  }
 String getParsedDate(String date)
  { 

  final dateTime = DateTime.parse(date);
   String formattedDate = DateFormat('MMM dd, yyyy • HH:mm:ss').format(dateTime);

    return formattedDate;
  }

   Future<void>  addComment(String comment,BuildContext context,WidgetRef ref) async{

     try {
        state = state.copyWith(isLoading: true);
        final addCommentRespone =await addCommentsUsecase.call(state.doucmentId??0, comment);
      if (addCommentRespone.isSuccess) {
       await initFetchComments();   
      //  Navigator.pop(context);
        final successSnackBar = SuccessSnackbarWidget(
          message: addCommentRespone.messages[0],
          duration: const Duration(seconds: 4),
        );
        
        ScaffoldMessenger.of(context).showSnackBar(successSnackBar.createSnackBar());
       //ref.invalidate(commentsPageProvider);
         // ref.invalidate(commentsPageProvider);
      
      } else {
        //Navigator.pop(context);
  
        final errorSnackbar = ErrorSnackbarWidget(
          message: addCommentRespone.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }
 // state = state.copyWith(isLoading: false);
     

  }

    Future<void> getDocumentId(int workFlowId) async{

     try {
         state = state.copyWith(isLoading: true);
      final _getDocumentIds = await getDocumentidsUsecase.call(workFlowId.toString());
      if (_getDocumentIds.isSuccess) {
       
        List<ResponseEntity> documentIds = _getDocumentIds.response;
        List<int> documentids = [];
        for (int i = 0; i < documentIds.length; i++) {
          documentids.add(documentIds[i].documentId);
        }
         state= state.copyWith(doucmentId:documentids[0]);
         initFetchComments();
        }else{
          state = state.copyWith(isLoading: false);
        }
       

    } catch (e) {
      state = state.copyWith(isLoading: false);
    }

     

  }

  Future<void> deleteComment(BuildContext context, String commentId,WidgetRef ref) async{
     try {
         state = state.copyWith(isLoading: true);
      final deleteCommentResponse = await deleteCommentsUsecase.call(commentId);
     if (deleteCommentResponse.isSuccess) {
      await initFetchComments();
       Navigator.pop(context);
       
        final successSnackBar = SuccessSnackbarWidget(
          message: deleteCommentResponse.messages[0],
          duration: const Duration(seconds: 1),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(successSnackBar.createSnackBar());
            
            //ref.invalidate(commentsPageProvider);
     
      } else {
        
  
        final errorSnackbar = ErrorSnackbarWidget(
          message: deleteCommentResponse.messages[0],
          duration: const Duration(seconds: 1),
        );
        ScaffoldMessenger.of(context)
            .showSnackBar(errorSnackbar.createSnackBar());
      }
      //state = state.copyWith(isLoading: false);
       

    } catch (e) {
      state = state.copyWith(isLoading: false);
    }


  }

 
 Future<void> updateComments(String commentId,String comment,BuildContext context,WidgetRef ref) async{
     try {
         state = state.copyWith(isLoading: true);
      final updateCommentResponse = await updateCommentsUsecase.call(commentId,comment);
     if (updateCommentResponse.isSuccess) {
        initFetchComments();
        Navigator.pop(context);
        final successSnackBar = SuccessSnackbarWidget(
          message: updateCommentResponse.messages[0],
          duration: const Duration(seconds: 1),
        );
         ScaffoldMessenger.of(context)
             .showSnackBar(successSnackBar.createSnackBar());
      
     
        
      } else {
        Navigator.pop(context);
  
        final errorSnackbar = ErrorSnackbarWidget(
          message: updateCommentResponse.messages[0],
          duration: const Duration(seconds: 1),
        );
        // ScaffoldMessenger.of(context)
        //     .showSnackBar(errorSnackbar.createSnackBar());
      }
      
       

    } catch (e) {
      state = state.copyWith(isLoading: false);
    }


  }
   

}