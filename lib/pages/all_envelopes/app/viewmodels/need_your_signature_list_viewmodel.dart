import 'package:em_signer_flutter/commons/components/snackbar/app/views/error_snackbar_widget.dart';
import 'package:em_signer_flutter/commons/components/snackbar/app/views/success_snackbar_widget.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_list_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/need_your_signature_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/bulk_sign_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_need_your_signature_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../commons/components/envelope/data/models/e_sign_params_dto.dart';
import '../../domain/usecases/bulk_esign_usecase.dart';

class NeedYourSignatureListViewmodel
    extends StateNotifier<NeedYourSignatureListState> {
  final GetNeedYourSignatureUsecase _getNeedYourSignatureUsecase;
  final BulkSignUsecase _bulkSignUsecase;
  final BulkeSignUsecase _bulkeSignUsecase;
  final String selectedYear;

  int currentPage = 1;
  bool isFetching = false;
  String startDate = "",
      declinedDate = "",
      recalledDate = "",
      declinedBy = "",
      purgedDate = "",
      voidedDate = "",
      inactiveDate = "",
      categoryName = "",
      docOwner="",
      lastSignedBy="",
      endDate="",
      expiryStartDate="",
      expiryEndDate="";

  NeedYourSignatureListViewmodel(
      this._getNeedYourSignatureUsecase, this.selectedYear,this._bulkSignUsecase, this._bulkeSignUsecase)
      : super(NeedYourSignatureListState()) {
    getNeedYourSignatureList(selectedYear);
  }

  void updateFilter({
    String? newDocOwner,
    String? newStartDate,
    String? newCategoryName,
    String? newLastSignedBy,
    String? newEndDate,
    String? newExpiryStartDate,
    String? newExpiryEndDate,
  }) {
    if (newDocOwner != null) docOwner = newDocOwner;
    if (newStartDate != null) startDate = newStartDate;
    if (newCategoryName!=null)  categoryName =newCategoryName;
    if (newLastSignedBy!=null)  lastSignedBy =newLastSignedBy;
    if (newEndDate!=null) endDate=newEndDate;
    if (newExpiryStartDate!=null) expiryStartDate=newExpiryStartDate;
    if(newExpiryEndDate!=null) expiryEndDate=newExpiryEndDate;

  }


  Future<void> getNeedYourSignatureList(String selectedYear) async {
    try {
      if (isFetching) return;
      isFetching = true;

      state = state.copyWith(isLoading: true);
      final needYourSignatureList = await _getNeedYourSignatureUsecase.call(
          10, currentPage, selectedYear,lastSignedBy,docOwner,startDate,categoryName,endDate,expiryStartDate,expiryEndDate);
      if (needYourSignatureList. isNotEmpty) {
        state = state.copyWith(
            isLoading: false,
            entitiesList: [...?state.entitiesList, ...needYourSignatureList],
            checkedItem: List<bool>.from(state.checkedItem)
              ..addAll(
                  List.generate(needYourSignatureList.length, (index) => false))
            // List<bool>.generate(needYourSignatureList.length, (index) => false),
            );
        currentPage++;
      } else {
        isFetching = false;
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    } finally {
      isFetching = false;
    }
  }

  void updateCheckedItem(int index, bool value) {
    // Update the checkedItem list at the specified index
    List<bool> updatedCheckedItems = List.from(state.checkedItem);
    updatedCheckedItems[index] = value;

    state = state.copyWith(checkedItem: updatedCheckedItems);
  }

  void resetCheckList() {
    int length = state.checkedItem.length;

    state.checkedItem.fillRange(0, length, false);
    state = state.copyWith(
      checkedItem: List<bool>.generate(length, (index) => false),
    );
    //boolList.fillRange(0, boolList.length, false);
  }

  Map<String, dynamic> selectedEnvelopes()
  {
    List<String> output =[];
   List< Map<String, dynamic>> bulkSignWorkflow = [];
    state.checkedItem.asMap().forEach((index, value) {
      if (value) {
           output.add(state.entitiesList![index].displayName!);
           Map<String, dynamic> workFlowMap = Map();
           workFlowMap['TemplateId'] = state.entitiesList?[index].templateId??0;
           workFlowMap['WorkFlowId'] = state.entitiesList?[index].workFlowId??0;
           workFlowMap['WorkflowType'] = state.entitiesList?[index].workflowtype??0;
           workFlowMap['IsSigner'] = true;
           bulkSignWorkflow.add(workFlowMap);


          }
        });
    return {
    'selectedEnvelopes': output,
    'workFlowDetails': bulkSignWorkflow,
  };
  }

Future<void> finishBulkSignUsingeSignV3(BuildContext context, List<Map<String, dynamic>> bulkWorkFlowDetails, ESignParamsDto entity, WidgetRef ref) async{
   try{
    state = state.copyWith(isLoading: true);
    final bulkeSignResponse = await _bulkeSignUsecase.call(bulkWorkFlowDetails, entity);
      Navigator.pop(context);
      Navigator.pop(context);
      Navigator.pop(context);
    if(bulkeSignResponse.isSuccess){
      final successSnackBar = SuccessSnackbarWidget(
          message: bulkeSignResponse.messages[0].toString(),
          duration: const Duration(seconds: 4),
        );
        
       
        ScaffoldMessenger.of(context).showSnackBar(successSnackBar.createSnackBar());
         
    }
     else
      {
      
         final errorSnackbar = ErrorSnackbarWidget(
          message: bulkeSignResponse.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context).showSnackBar(errorSnackbar.createSnackBar());
      }
      
     ref.read(isBulkSignEnabled.notifier).state = false;
     ref.invalidate(needYourSignatureListProvider);
     

   }catch (e) {
      state = state.copyWith(isLoading: false);
    } finally {
      
    }
  
}
  

   Future<void> finishBulkSign(BuildContext context, String signatureImage, List<Map<String, dynamic>> bulkWorkFlowDetails,WidgetRef ref) async {
     try {
      

      state = state.copyWith(isLoading: true);
      final bulkSignResponse = await _bulkSignUsecase.call(signatureImage, bulkWorkFlowDetails);
      Navigator.pop(context);
      Navigator.pop(context);
      
      if(bulkSignResponse.isSuccess)
      {
        
          final successSnackBar = SuccessSnackbarWidget(
          message: bulkSignResponse.messages[0].toString(),
          duration: const Duration(seconds: 4),
        );
        
       
        ScaffoldMessenger.of(context).showSnackBar(successSnackBar.createSnackBar());
         
       
      }
      else
      {
      
         final errorSnackbar = ErrorSnackbarWidget(
          message: bulkSignResponse.messages[0],
          duration: const Duration(seconds: 4),
        );
        ScaffoldMessenger.of(context).showSnackBar(errorSnackbar.createSnackBar());
      }
      
     ref.read(isBulkSignEnabled.notifier).state = false;
     ref.invalidate(needYourSignatureListProvider);
     

       
     
    } catch (e) {
      state = state.copyWith(isLoading: false);
    } finally {
      
    }
    

   }
   void resetPageNumber(int newPageNumber) {
    currentPage = newPageNumber;
  }
 
void clearList() {
    state = state.copyWith(isLoading: false, entitiesList: []);
  }
 
}
