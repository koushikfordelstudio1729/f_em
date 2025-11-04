import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/completed_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/declined_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/envelope_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/inactive_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/recalled_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_all_envelopes_usecase.dart';
import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AllEnvelopeListViewmodel extends StateNotifier<EnvelopeListState> {
  final GetAllEnvelopesUsecase _getAllEnvelopesUsecase;
  final CompletedListViewmodel _completedListViewmodel;
  final DeclinedListViewmodel _declinedListViewmodel;
  final RecalledListViewmodel _recalledListViewmodel;
  final InactiveListViewmodel _inactiveListViewmodel;

  final String status;
  final String selectedyear;

  int _currentPage = 1; // Track the current page
  bool isFetching = false;
  String docOwner = "",
      startDate = "",
      categoryName = "",
      endDate = "",
      expirayStartDate = "",
      expirayEndDate = "";
  // Prevent multiple simultaneous fetches

  AllEnvelopeListViewmodel(
      this._getAllEnvelopesUsecase,
      this._completedListViewmodel,
      this._declinedListViewmodel,
      this._recalledListViewmodel,
      this.status,
      this.selectedyear,
      this._inactiveListViewmodel)
      : super(
          EnvelopeListState(),
        ) {
    if (status == "All envelopes") {
      getAllEnvelopesList(); // Initial fetch
    } else if (status == "Completed") {
      fetchCompletedList();
    } else if (status == "Declined") {
      fetchDeclinedList();
    } else if (status == 'Inactive') {
      fetchInactiveList();
    } else if (status == 'Recalled') {
      fetchRecalledList();
    }
  }
  void resetPageNumber(int newPageNumber) {
    _currentPage = newPageNumber;
  }

  Future<void> fetchInactiveList() async {
    try {
      // Fetch the list from CompletedListViewmodel
      final inactiveList =
          await _inactiveListViewmodel.getInactiveList(selectedyear);

      // Convert to List<AllEnvelopeDataEntity> using the `toAllEnvelope` method
      final inactivelist =
          inactiveList.map((entity) => entity.toAllEnvelope()).toList();

      // Update the state with the converted list
      state = state.copyWith(
          isLoading: false,
          allentitiesList: [...?state.allentitiesList, ...inactivelist]);
    } catch (error) {
      // Handle errors if the API call fails
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> fetchCompletedList() async {
    try {
      // Fetch the list from CompletedListViewmodel
      final needYourSignatureList =
          await _completedListViewmodel.getNeedYourSignatureList(selectedyear);

      // Convert to List<AllEnvelopeDataEntity> using the `toAllEnvelope` method
      final signatureList = needYourSignatureList
          .map((entity) => entity.toAllEnvelope())
          .toList();

      // Update the state with the converted list
      state = state.copyWith(
          isLoading: false,
          allentitiesList: [...?state.allentitiesList, ...signatureList]);
    } catch (error) {
      // Handle errors if the API call fails
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> getAllEnvelopesList(
      {int pageSize = 10, int? currentPage}) async {
    try {
      // Prevent multiple simultaneous fetches
      if (isFetching) return;
      isFetching = true;
      List<AllEnvelopeDataEntity> allEnvelopesSecondPage = [];

      // Set loading state
      state = state.copyWith(isLoading: true);

      final pageNumber = currentPage ?? _currentPage;

      // Fetch the envelopes list for the current page
      final allEnvelopesFirstPage = await _getAllEnvelopesUsecase.call(
          pageSize,
          pageNumber,
          selectedyear,
          categoryName,
          startDate,
          docOwner,
          endDate,
          expirayStartDate,
          expirayEndDate);
      if (allEnvelopesFirstPage.isNotEmpty) {
        allEnvelopesSecondPage = await _getAllEnvelopesUsecase.call(
            pageSize,
            pageNumber + 1,
            selectedyear,
            categoryName,
            startDate,
            docOwner,
            endDate,
            expirayStartDate,
            expirayEndDate);
      }

      final getAllEnvelopesList = [
        ...allEnvelopesFirstPage,
        ...allEnvelopesSecondPage
      ];

      print('getAllEnvelopesList - $getAllEnvelopesList');

      if (getAllEnvelopesList.isNotEmpty) {
        // Append the new data to the existing list
        state = state.copyWith(
          isLoading: false,
          allentitiesList: [...?state.allentitiesList, ...getAllEnvelopesList],
        );

        // Increment the page number for the next request
        _currentPage += 2;
      } else {
        isFetching = false;
        // Handle the case where there are no more items to fetch
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      // Handle errors
      state = state.copyWith(isLoading: false);
    } finally {
      isFetching = false; // Reset fetching flag
    }
  }

  void updateWithCompletedList(List<EnvelopeDataEntity> completedList) async {
    final completedEntitiesList;
    state = state.copyWith(
      isLoading: true,
    );
    completedEntitiesList =
        completedList.map((e) => e.toAllEnvelope()).toList();
    state = state.copyWith(
        isLoading: false, allentitiesList: completedEntitiesList);
  }

  Future<void> fetchDeclinedList() async {
    try {
      // Fetch the list from CompletedListViewmodel
      final declinedEnvelopesList =
          await _declinedListViewmodel.getDeclinedList(selectedyear);

      // Convert to List<AllEnvelopeDataEntity> using the `toAllEnvelope` method
      final declinedList = declinedEnvelopesList
          .map((entity) => entity.toAllEnvelope())
          .toList();

      // Update the state with the converted list
      state = state.copyWith(
          isLoading: false,
          allentitiesList: [...?state.allentitiesList, ...declinedList]);
    } catch (error) {
      // Handle errors if the API call fails
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> fetchRecalledList() async {
    try {
      // Fetch the list from CompletedListViewmodel
      final recalledEnvelopesList =
          await _recalledListViewmodel.getRecalledList(selectedyear);

      // Convert to List<AllEnvelopeDataEntity> using the `toAllEnvelope` method
      final recalledList = recalledEnvelopesList
          .map((entity) => entity.toAllEnvelope())
          .toList();

      // Update the state with the converted list
      state = state.copyWith(
          isLoading: false,
          allentitiesList: [...?state.allentitiesList, ...recalledList]);
    } catch (error) {
      // Handle errors if the API call fails
      state = state.copyWith(isLoading: false);
    }
  }

  // React to status changes
  void updateStatus(String newStatus, BuildContext context) {
    if (newStatus == AppLocalizations.of(context)!.completed) {
      fetchCompletedList();
    } else if (newStatus == AppLocalizations.of(context)!.recalled) {
      fetchRecalledList();
    } else if (newStatus == AppLocalizations.of(context)!.declined) {
      fetchDeclinedList();
    } else if (newStatus == AppLocalizations.of(context)!.inactive) {
      fetchInactiveList();
    } else {
      getAllEnvelopesList();
    }
  }

  void clearList() {
    state = state.copyWith(isLoading: false, allentitiesList: []);
  }

  void updateFilter({
    String? newDocOwner,
    String? newStartDate,
    String? newCategoryName,
    String? newEndDate,
    String? newExpiryStartDate,
    String? newExpiryEndDate,
  }) {
    if (newDocOwner != null) docOwner = newDocOwner;
    if (newStartDate != null) startDate = newStartDate;
    if (newCategoryName != null) categoryName = newCategoryName;
    if (newEndDate != null) endDate = newEndDate;
    if (newExpiryStartDate != null) expirayStartDate = newExpiryStartDate;
    if (newExpiryEndDate != null) expirayEndDate = newExpiryEndDate;
  }
}


// class AllEnvelopeListViewmodel extends StateNotifier<EnvelopeListState>{

//   final GetAllEnvelopesUsecase _getAllEnvelopesUsecase;

//   int _currentPage = 1; // Track the current page
//   bool isFetching = false; // Prevent multiple simultaneous fetches

//   AllEnvelopeListViewmodel(this._getAllEnvelopesUsecase):super(EnvelopeListState()){
//     getAllEnvelopesList();
//   }
  

//   Future<void> getAllEnvelopesList() async{
//     try{
//       if (state.isLoading) return; // Prevent multiple fetches simultaneously
//       state = state.copyWith(isLoading: true);
      
//       state = state.copyWith(isLoading: true);
//       final getAllEnvelopesList = await _getAllEnvelopesUsecase.call(10, _currentPage);
//       if(getAllEnvelopesList.isNotEmpty){
//           state = state.copyWith(isLoading: false, allentitiesList: getAllEnvelopesList);
//           _currentPage++;
//       }else{
//         isFetching=false;
//       }
//     }catch(e){
//       state = state.copyWith(isLoading: false);
//     }
//   }
// }