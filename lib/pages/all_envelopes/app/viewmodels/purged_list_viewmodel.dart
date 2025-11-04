import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/getpurged_list_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'purged_list_state.dart';

class PurgedListViewmodel extends StateNotifier<PurgedListState> {
  final GetpurgedListUsecase _getpurgedListUsecase;
  final String selectedYear;

  int _currentPage = 1;
  bool isFetching = false;
  String docOwner = "",
      startDate = "",
      declinedDate = "",
      recalledDate = "",
      declinedBy = "",
      purgedDate = "",
      voidedDate = "",
      inactiveDate = "",
      categoryName = "";

  PurgedListViewmodel(this._getpurgedListUsecase, this.selectedYear)
      : super(PurgedListState()) {
    getPurgedList(selectedYear);
  }

  void resetPageNumber(int newPageNumber) {
    _currentPage = newPageNumber;
  }

  void updateFilter({
    String? newDocOwner,
    String? newStartDate,
    String? newDeclinedDate,
    String? newRecalledDate,
    String? newDeclinedBy,
    String? newPurgedDate,
    String? newVoidedDate,
    String? newInactiveDate,
    String? newCategoryName,
  }) {
    if (newDocOwner != null) docOwner = newDocOwner;
    if (newStartDate != null) startDate = newStartDate;
    if (newDeclinedDate != null) declinedDate = newDeclinedDate;
    if (newRecalledDate != null) recalledDate = newRecalledDate;
    if (newDeclinedBy != null) declinedBy = newDeclinedBy;
    if (newPurgedDate != null) purgedDate = newPurgedDate;
    if (newVoidedDate != null) voidedDate = newVoidedDate;
    if (newInactiveDate != null) inactiveDate = newInactiveDate;
    if (newCategoryName != null) categoryName = newCategoryName;
  }

  Future<void> getPurgedList(String selectedYear) async {
    try {
      if (isFetching) return;

      isFetching = true;
      List<EnvelopeDataEntity> purgedListSecond = [];

      final purgedListFirst = await _getpurgedListUsecase.call(
          10, _currentPage, selectedYear, purgedDate, categoryName);
      if (purgedListFirst.isNotEmpty) {
        purgedListSecond = await _getpurgedListUsecase.call(
            10, _currentPage + 1, selectedYear, purgedDate, categoryName);
      }

      final purgedList = [...purgedListFirst, ...purgedListSecond];

      if (purgedList.isNotEmpty) {
        state = state.copyWith(
          isLoading: false,
          entitiesList: [...state.entitiesList, ...purgedList],
        );
        _currentPage += 2;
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

  void clearList() {
    state = state.copyWith(isLoading: false, entitiesList: []);
  }
}
