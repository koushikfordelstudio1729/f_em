import 'dart:ui';

import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/signing_order_page_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/signing_order_entities/signatories_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/signing_order_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class SigningOrderViemodel extends StateNotifier<SigningOrderPageState>{
  final SigningOrderUsecase signingOrderUsecase;
  final int workFlowId;

  SigningOrderViemodel(this.signingOrderUsecase,this.workFlowId):super(SigningOrderPageState())
  {
      getSigningOrder();
  }


  Future<void> getSigningOrder() async
  {
    state = state.copyWith(isLoading: true);
    final signingOrderRespone  = await signingOrderUsecase.call(workFlowId);
    if(signingOrderRespone.signatories_entity!=[])
    {
      state = state.copyWith(
          isLoading: false,
          listOfSignatorires: signingOrderRespone.signatories_entity,
          workflowType: signingOrderRespone.workFlowType,
          initiatorDetailsEntity: signingOrderRespone.initiatorEntity,
          recalledSignatories: signingOrderRespone.signatories_entity!.where((signatory) => signatory.status == 'Recalled') .toList(),
          otherSignatories: signingOrderRespone.signatories_entity!.where((signatory) => signatory.status != 'Recalled') .toList()
          );
      ;
    }
    else{
      state = state.copyWith(isLoading: false);
    }
  }

  String getStatus(String status, int signerType)
  {
      if(signerType ==1 &&( status == 'Pending'||status == 'Delegate Pending'))
      {
          return 'Yet to sign';
      }
       if(signerType ==1 &&( status == 'Pending'||status == 'Delegate Pending'))
      {
          return 'Yet to sign';
      }
      else
      {
          return 'Yet to review';
      }
  }
    String getSignerStatus(String status, int signerType){
      if(signerType == 2 && status == 'Pending'){
        return 'Yet to review';
      }
      else if( (status == 'Pending' && signerType == 1)||status == 'Delegate Pending')
      {
          return 'Yet to Sign';
      }
      else if( status == 'Signed'||status == 'Delegate Signed')
      {
          return 'Signed';
      }
      else if( status == 'Declined'||status == 'Delegate Declined')
      {
          return 'Declined';
      }
      else if(status == 'Reviewed'){
        return 'Reviewed';
      }
      else
      {
          return '';
      }
  }

    Color TextgetColor(String status) {
      if (status == 'Signed'||status =='Reviewed'||status == 'Delegate signed') {
        return AppColors.stateGreen800;
      } else if (status =='Recalled') {
        return AppColors.accentIndigo800;
      } else if(status == 'Pending'||status == 'Delegate Pending') {
        return AppColors.brandSecondary800;
      }
      else if(status == 'Declined')
      {
          return AppColors.stateRed800;
      }
      else
      {
        return AppColors.brandNeutral100;
      }
    }
    Color getInitiatorColor(){
      return AppColors.stateGreen200;
    }
    Color getColor(String status) {
      if (status == 'Signed'||status =='Reviewed'||status == 'Delegate signed') {
        return AppColors.stateGreen100;
      } else if (status =='Recalled') {
        return AppColors.accentIndigo100;
      } else if(status == 'Pending'||status == 'Delegate Pending') {
        return AppColors.brandSecondary100;
      }
      else if(status == 'Declined')
      {
          return AppColors.stateRed100;
      }
      else
      {
        return AppColors.brandNeutral100;
      }
      
    }


   Color getOuterCircleColor(String status) {
      if (status == 'Signed'||status =='Reviewed') {
        return AppColors.stateGreen200;
      } else if (status =='Recalled') {
        return AppColors.accentIndigo200;
      } else if(status == 'Pending') {
        return AppColors.brandSecondary200;
      }
      else if(status == 'Declined')
      {
          return AppColors.stateRed200;
      }
      else if(status == 'Not yet started')
      {
        return AppColors.white;
      }
      else
      {
        return AppColors.brandNeutral100;
      }
    }
    Color getInnerCircleColor(String status) {
      if (status == 'Signed'||status =='Reviewed'||status =='Delegate Signed') {
        return AppColors.stateGreen400;
      } else if (status =='Recalled') {
        return AppColors.accentIndigo400;
      } else if(status == 'Pending'||status =='Delegate Pending') {
        return AppColors.brandSecondary400;
      }
      else if(status == 'Declined')
      {
          return AppColors.stateRed600;
      }
      else if(status == 'Not yet started')
      {
        return AppColors.brandNeutral400;
      }
      else if(status =='Delegated')
      {
    return AppColors.brandNeutral400;
      }
      else
      {
        return AppColors.brandNeutral100;
      }
  
    }
    String formatDate(String date)
    {
      DateTime parsedDate = DateFormat("M/d/yyyy h:mm:ss a").parse(date);
      String dateFormated = DateFormat('MMM dd,yyyy h:mm:ss').format(parsedDate);
      return dateFormated;
    }
    
   String getRecalledDate(String recalledDate) {
        try {
      DateTime parsedDate = DateFormat('dd/MM/yyyy HH:mm:ss').parse(recalledDate);
      String formattedDate =
          '${DateFormat('MMM d').format(parsedDate)} ${DateFormat('yyyy').format(parsedDate)} ${DateFormat('hh:mm:ss').format(parsedDate)}';
      return formattedDate;
    } catch (e) {
      return '';
    
    }
  }

}