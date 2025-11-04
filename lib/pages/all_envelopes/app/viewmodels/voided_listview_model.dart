import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/voided_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_voided_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VoidedListviewModel extends StateNotifier<VoidedListState> {
  final GetVoidedUsecase _getVoidedUsecase;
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

  VoidedListviewModel(this._getVoidedUsecase, this.selectedYear)
      : super(VoidedListState()) {
    getVoidedlist(selectedYear);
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

  Future<void> getVoidedlist(String selectedYear) async {
    try {
      if (isFetching) return;

      state = state.copyWith(isLoading: true);
      List<EnvelopeDataEntity> voidedListSecond = [];

      final voidedListFirst = await _getVoidedUsecase.call(
          10, _currentPage, selectedYear, voidedDate, categoryName);
      if (voidedListFirst.isNotEmpty) {
        voidedListSecond = await _getVoidedUsecase.call(
            10, _currentPage + 1, selectedYear, voidedDate, categoryName);
      }

      final voidedList = [...voidedListFirst, ...voidedListSecond];

      if (voidedList.isNotEmpty) {
        state = state.copyWith(
            isLoading: false,
            entitiesList: [...state.entitiesList, ...voidedList]);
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
}
