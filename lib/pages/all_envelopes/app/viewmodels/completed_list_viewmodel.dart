import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/completed_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_completed_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CompletedListViewmodel extends StateNotifier<CompletedListState> {
  final GetCompletedUsecase _getCompletedUsecase;
  final String selectedyear;
  int _currentPage = 1; // Track the current page
  bool isFetching = false; // Prevent multiple simultaneous fetches
  String startDate = "",
      categoryName = "",
      completedStartDate = "",
      completedEndDate = "",
      endDate = "",
      docOwner = "",
      expiryStartDate = "",
      expiryEndDate = "";

  CompletedListViewmodel(this._getCompletedUsecase, this.selectedyear)
      : super(CompletedListState()) {
    getNeedYourSignatureList(selectedyear);
  }

  void updateFilter({
    String? newDocOwner,
    String? newStartDate,
    String? newCategoryName,
    String? newCompletedStartDate,
    String? newCompletedEndDate,
    String? newEndDate,
    String? newExpiryStartDate,
    String? newExpiryEndDate,
  }) {
    if (newDocOwner != null) docOwner = newDocOwner;
    if (newStartDate != null) startDate = newStartDate;
    if (newCategoryName != null) categoryName = newCategoryName;
    if (newCompletedStartDate != null)
      completedStartDate = newCompletedStartDate;
    if (newCompletedEndDate != null) completedEndDate = newCompletedEndDate;
    if (newEndDate != null) endDate = newEndDate;
    if (newExpiryStartDate != null) expiryStartDate = newExpiryStartDate;
    if (newExpiryEndDate != null) expiryEndDate = newExpiryEndDate;
  }

  void resetPageNumber(int newPageNumber) {
    _currentPage = newPageNumber;
  }

  Future<List<EnvelopeDataEntity>> getNeedYourSignatureList(
      String selectedyear) async {
    try {
      if (isFetching) return []; // Return an empty list if already fetching
      isFetching = true;
      List<EnvelopeDataEntity> completedSecondPage = [];

      state = state.copyWith(isLoading: true);

      final completedFirstPage = await _getCompletedUsecase.call(
          10,
          _currentPage,
          selectedyear,
          docOwner,
          startDate,
          categoryName,
          endDate,
          completedStartDate,
          completedEndDate,
          expiryStartDate,
          expiryEndDate);
      if (completedFirstPage.isNotEmpty) {
        completedSecondPage = await _getCompletedUsecase.call(
            10,
            _currentPage + 1,
            selectedyear,
            docOwner,
            startDate,
            categoryName,
            endDate,
            completedStartDate,
            completedEndDate,
            expiryStartDate,
            expiryEndDate);
      }

      final needYourSignatureList = [
        ...completedFirstPage,
        ...completedSecondPage
      ];

      if (needYourSignatureList.isNotEmpty) {
        // Update the state with new entities, append to the existing list
        state = state.copyWith(
            isLoading: false,
            entitiesList: [...?state.entitiesList, ...needYourSignatureList]);
        _currentPage += 2;

        print('Fetched the completed list'); // Increment the page number
      } else {
        print('There no data to fetch');
        // No more items to fetch
        state = state.copyWith(isLoading: false);
        isFetching = false;
      }

      // Return the list of EnvelopeDataEntity
      return needYourSignatureList;
    } catch (e) {
      state = state.copyWith(isLoading: false);
      throw Exception("Failed to fetch signature list: $e");
    } finally {
      isFetching = false; // Reset fetching flag
    }
  }

  void clearList() {
    state = state.copyWith(isLoading: false, entitiesList: []);
  }
}
