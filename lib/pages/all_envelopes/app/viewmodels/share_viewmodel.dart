import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/share_enevelope_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/share_enevelope_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/snackbar/app/views/success_snackbar_widget.dart';

class ShareViewmodel extends StateNotifier<ShareEnevelopeState>{
  final ShareEnevelopeUsecase _shareEnevelopeUsecase;

  ShareViewmodel(this._shareEnevelopeUsecase): super(ShareEnevelopeState());

  Future<void> shareEnvelope(BuildContext context, int  workflowId, String emailid, String? share_message, bool isAttachmentsincluded) async{
    try{
        state = state.copyWith(isLoading: true);
        final shareEnvelopeResponse =   await _shareEnevelopeUsecase.call(workflowId, emailid, share_message, isAttachmentsincluded);
        if(shareEnvelopeResponse.isSuccess){
          Navigator.pop(context);
          final successSnackbar = SuccessSnackbarWidget(
                  message: shareEnvelopeResponse.messages.first,
                  duration: const Duration(seconds: 3),
                );
                
            ScaffoldMessenger.of(context).showSnackBar(
            successSnackbar.createSnackBar()  );
          }else{
            Navigator.pop(context);
            final errorSnackbar = ErrorSnackbarWidget(message: shareEnvelopeResponse.messages[0], duration: const Duration(seconds: 4),);
            ScaffoldMessenger.of(context).showSnackBar(
              errorSnackbar.createSnackBar());
          }
          state = state.copyWith( isLoading: false);
        
        
    }catch(e){
      state = state.copyWith(isLoading: false);
    }
  }

}