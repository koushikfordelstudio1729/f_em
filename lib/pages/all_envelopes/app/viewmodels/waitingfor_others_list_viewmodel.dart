import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/waiting_for_others_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_waitingforothers_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class WaitingforOthersListViewModel
    extends StateNotifier<WaitingforothersListState> {
  final GetWaitingforothersUsecase _getWaitingforothersUsecase;
  final String selectedYear;

 int _currentPage = 1;
  bool isFetching = false;
  String startDate = "",
      categoryName = "",
      docOwner="",
      lastSignedBy="",
      endDate="",
      expiryStartDate="",
      expiryEndDate="";

  WaitingforOthersListViewModel(this._getWaitingforothersUsecase, this.selectedYear)
      : super(WaitingforothersListState()) {
    getWaitingforOthersList(selectedYear);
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
    if (newExpiryStartDate!=null) expiryStartDate= newExpiryStartDate;
    if (newExpiryEndDate!=null) expiryEndDate=newExpiryEndDate;

  }


  Future<void> getWaitingforOthersList(String selectedYear) async {
    try {
      if (isFetching) return;
      isFetching = true;

      state = state.copyWith(isLoading: true);
      final waitingforOthersList =
          await _getWaitingforothersUsecase.call(10, _currentPage, selectedYear,lastSignedBy,docOwner,startDate,categoryName,endDate,expiryStartDate,expiryEndDate);
      if (waitingforOthersList.isNotEmpty) {
        state = state.copyWith(
          isLoading: false,
          entitiesList: [...state.entitiesList, ...waitingforOthersList],
        );
        _currentPage++;
      }else{
        isFetching=false;
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      state = state.copyWith(isLoading: false);
    }finally {
      isFetching = false;
    }
  }

   void clearList() {
    state = state.copyWith(isLoading: false, entitiesList: []);
  }

  void resetPageNumber(int newPageNumber) {
    _currentPage = newPageNumber;
  }


}
