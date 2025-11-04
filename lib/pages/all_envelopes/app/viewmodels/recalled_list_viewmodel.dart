import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/recalled_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_recalled_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RecalledListViewmodel extends StateNotifier<RecalledListState> {
  final GetRecalledUsecase _getRecalledUsecase;
  final String selectedYear;
  int _currentPage = 1; // Track the current page
  bool isFetching = false;
  String docOwner = "",
      startDate = "",
      recalledDate = "",
      categoryName = "",
      recalledEndDate = "",
      recalledBy = "",
      endDate = "",
      expiryStartDate = "",
      expiryEndDate = ""; //Prevent multiple simultaneous fetches

  RecalledListViewmodel(this._getRecalledUsecase, this.selectedYear)
      : super(RecalledListState()) {
    getRecalledList(selectedYear);
  }

  void resetPageNumber(int newPageNumber) {
    _currentPage = newPageNumber;
  }

  void updateFilter({
    String? newDocOwner,
    String? newStartDate,
    String? newRecalledDate,
    String? newCategoryName,
    String? newRecalledEndDate,
    String? newRecalledBy,
    String? newEndDate,
    String? newExpiryStartDate,
    String? newExpiryEndDate,
  }) {
    if (newDocOwner != null) docOwner = newDocOwner;
    if (newStartDate != null) startDate = newStartDate;
    if (newRecalledDate != null) recalledDate = newRecalledDate;
    if (newCategoryName != null) categoryName = newCategoryName;
    if (newRecalledEndDate != null) recalledEndDate = newRecalledEndDate;
    if (newRecalledBy != null) recalledBy = newRecalledBy;
    if (newEndDate != null) endDate = newEndDate;
    if (newExpiryStartDate != null) expiryStartDate = newExpiryStartDate;
    if (newExpiryEndDate != null) expiryEndDate = newExpiryEndDate;
  }

  Future<List<EnvelopeDataEntity>> getRecalledList(String selectedYear) async {
    try {
      if (isFetching) return []; // Return an empty list if already fetching
      isFetching = true;

      state = state.copyWith(isLoading: true);
      List<EnvelopeDataEntity> getRecalledListSecond = [];

      final getRecalledListFirst = await _getRecalledUsecase.call(
          10,
          _currentPage,
          selectedYear,
          recalledDate,
          categoryName,
          startDate,
          endDate,
          docOwner,
          recalledEndDate,
          expiryStartDate,
          expiryEndDate);
      if (getRecalledListFirst.isNotEmpty) {
        getRecalledListSecond = await _getRecalledUsecase.call(
            10,
            _currentPage + 1,
            selectedYear,
            recalledDate,
            categoryName,
            startDate,
            endDate,
            docOwner,
            recalledEndDate,
            expiryStartDate,
            expiryEndDate);
      }

      final getRecalledList = [
        ...getRecalledListFirst,
        ...getRecalledListSecond
      ];

      if (getRecalledList.isNotEmpty) {
        // Update the state with new entities, append to the existing list
        state = state.copyWith(
            isLoading: false,
            entitiesList: [...?state.entitiesList, ...getRecalledList]);
        _currentPage += 2; // Increment the page number
      } else {
        // No more items to fetch
        isFetching = false;
        state = state.copyWith(isLoading: false);
      }

      // Return the list of EnvelopeDataEntity
      return getRecalledList;
    } catch (e) {
      state = state.copyWith(isLoading: false);
      throw Exception("Failed to fetch recalled list: $e");
    } finally {
      isFetching = false; // Reset fetching flag
    }
  }

  void clearList() {
    state = state.copyWith(isLoading: false, entitiesList: []);
  }

  // Future<void> getRecalledList() async {
  //   try {
  //     if (isFetching) return;
  //     isFetching = true;

  //     state = state.copyWith(isLoading: true);
  //     final recalledList =
  //         await _getRecalledUsecase.getReaclledEnvelopes(10, _currentPage);
  //     if (recalledList.isNotEmpty) {
  //       state = state.copyWith(
  //         isLoading: false,
  //         entitiesList: [...?state.entitiesList, ...recalledList],
  //       );
  //       _currentPage++;
  //     } else {
  //       isFetching = false;
  //     }
  //   } catch (e) {
  //     state = state.copyWith(isLoading: false);
  //   } finally {
  //     isFetching = false;
  //   }
  // }
}
