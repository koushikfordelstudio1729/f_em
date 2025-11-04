import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/inactive_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/usecases/get_inactivelist_usecase.dart';

class InactiveListViewmodel extends StateNotifier<InactiveState> {
  final GetInactivelistUsecase _getInactiveUsecase;
  final String selectedyear;

  int currentPage = 1;
  bool isFetching = false;

  String docOwner = "",
      startDate = "",
      inactiveDate = "",
      categoryName = "",
      inactiveEndDate = "",
      endDate = "",
      expiryStartDate = "",
      expiryEndDate = "";

  InactiveListViewmodel(this._getInactiveUsecase, this.selectedyear)
      : super(InactiveState()) {
    getInactiveList(selectedyear);
  }

  void resetPageNumber(int newPageNumber) {
    currentPage = newPageNumber;
  }

  void updateFilter({
    String? newDocOwner,
    String? newStartDate,
    String? newInactiveDate,
    String? newCategoryName,
    String? newInactiveEndDate,
    String? newEndDate,
    String? newExpiryStartDate,
    String? newExpiryEndDate,
  }) {
    if (newDocOwner != null) docOwner = newDocOwner;
    if (newStartDate != null) startDate = newStartDate;
    if (newInactiveDate != null) inactiveDate = newInactiveDate;
    if (newCategoryName != null) categoryName = newCategoryName;
    if (newInactiveEndDate != null) inactiveEndDate = newInactiveEndDate;
    if (newEndDate != null) endDate = newEndDate;
    if (newExpiryStartDate != null) expiryStartDate = newExpiryStartDate;
    if (newExpiryEndDate != null) expiryEndDate = newExpiryEndDate;
  }

  Future<List<EnvelopeDataEntity>> getInactiveList(String selectedYear) async {
    try {
      if (isFetching) return [];

      isFetching = true;
      List<EnvelopeDataEntity> inactiveListSecond = [];

      state = state.copyWith(isLoading: true);
      final inactiveListFirst = await _getInactiveUsecase.call(
          10,
          currentPage,
          selectedYear,
          inactiveDate,
          categoryName,
          startDate,
          endDate,
          docOwner,
          expiryStartDate,
          expiryEndDate,
          inactiveEndDate);
      if (inactiveListFirst.isNotEmpty) {
        inactiveListSecond = await _getInactiveUsecase.call(
            10,
            currentPage + 1,
            selectedYear,
            inactiveDate,
            categoryName,
            startDate,
            endDate,
            docOwner,
            expiryStartDate,
            expiryEndDate,
            inactiveEndDate);
      }

      final inactiveList = [...inactiveListFirst, ...inactiveListSecond];

      if (inactiveList.isNotEmpty) {
        state = state.copyWith(
            isLoading: false,
            entitiesList: [...?state.entitiesList, ...inactiveList]);
        if (inactiveList.length == 10) {
          currentPage += 2;
        }
      } else {
        isFetching = false;
        state = state.copyWith(isLoading: false);
      }

      return inactiveList;
    } catch (e) {
      state = state.copyWith(isLoading: false);
      throw Exception("Failed to fetch inactive list: $e");
    } finally {
      isFetching = false;
    }
  }

  void clearList() {
    state = state.copyWith(isLoading: false, entitiesList: []);
  }
}
