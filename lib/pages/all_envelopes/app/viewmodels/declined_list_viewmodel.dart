import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/declined_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_declined_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DeclinedListViewmodel extends StateNotifier<DeclinedListState> {
  final GetDeclinedUsecase _getDeclinedUsecase;
  final String selectedyear;
  int _currentPage = 1; // Track the current page
  bool isFetching = false; // Prevent multiple simultaneous fetches
  String docOwner = "",
      startDate = "",
      declinedStartDate = "",
      declinedEndDate = "",
      recalledDate = "",
      declinedBy = "",
      catergoryName = "",
      endDate = "",
      expiryStartDate = "",
      expiryEndDate = "";

  DeclinedListViewmodel(this._getDeclinedUsecase, this.selectedyear)
      : super(DeclinedListState()) {
    getDeclinedList(selectedyear);
  }

  void updateFilter({
    String? newDocOwner,
    String? newStartDate,
    String? newDeclinedDate,
    String? newDeclinedBy,
    String? newCategoryName,
    String? newDeclinedEndDate,
    String? newEndDate,
    String? newExpiryStartDate,
    String? newExpiryEndDate,
  }) {
    if (newDocOwner != null) docOwner = newDocOwner;
    if (newStartDate != null) startDate = newStartDate;
    if (newEndDate != null) endDate = newEndDate;
    if (newDeclinedDate != null) declinedStartDate = newDeclinedDate;
    if (newDeclinedBy != null) declinedBy = newDeclinedBy;
    if (newCategoryName != null) catergoryName = newCategoryName;
    if (newDeclinedEndDate != null) declinedEndDate = newDeclinedEndDate;
    if (newExpiryStartDate != null) expiryStartDate = newExpiryStartDate;
    if (newExpiryEndDate != null) expiryEndDate = newExpiryEndDate;
  }

  void resetPageNumber(int newPageNumber) {
    _currentPage = newPageNumber;
  }

  Future<List<EnvelopeDataEntity>> getDeclinedList(String selectedyear) async {
    try {
      if (isFetching) return []; // Return an empty list if already fetching
      isFetching = true;

      state = state.copyWith(isLoading: true);
      List<EnvelopeDataEntity> getDeclinedListSecond = [];

      final getDeclinedListFirst = await _getDeclinedUsecase.call(
          10,
          _currentPage,
          selectedyear,
          declinedStartDate,
          declinedBy,
          catergoryName,
          declinedEndDate,
          expiryStartDate,
          expiryEndDate,
          startDate,
          endDate,
          docOwner);
      if (getDeclinedListFirst.isNotEmpty) {
        getDeclinedListSecond = await _getDeclinedUsecase.call(
            10,
            _currentPage + 1,
            selectedyear,
            declinedStartDate,
            declinedBy,
            catergoryName,
            declinedEndDate,
            expiryStartDate,
            expiryEndDate,
            startDate,
            endDate,
            docOwner);
      }
      final getDeclinedList = [
        ...getDeclinedListFirst,
        ...getDeclinedListSecond
      ];

      if (getDeclinedList.isNotEmpty) {
        // Update the state with new entities, append to the existing list
        state = state.copyWith(
            isLoading: false,
            entitiesList: [...?state.entitiesList, ...getDeclinedList]);
        _currentPage += 2; // Increment the page number
      } else {
        // No more items to fetch
        isFetching = false;
        state = state.copyWith(isLoading: false);
      }

      // Return the list of EnvelopeDataEntity
      return getDeclinedList;
    } catch (e) {
      state = state.copyWith(isLoading: false);
      throw Exception("Failed to fetch declined list: $e");
    } finally {
      isFetching = false; // Reset fetching flag
    }
  }

  void clearList() {
    state = state.copyWith(isLoading: false, entitiesList: []);
  }
}
