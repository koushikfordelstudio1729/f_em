import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/drafts_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/usecases/get_drafts_usecase.dart';

class DraftsListViewmodel extends StateNotifier<DraftsListState> {
  final GetDraftsUsecase _getDraftsUsecase;
  final String selectedyear;
  int _currentPage = 1; // Track the current page
  bool isFetching = false;
  DraftsListViewmodel(this._getDraftsUsecase, this.selectedyear)
      : super(DraftsListState()) {
    getDraftsList(selectedyear);
  }
  Future<void> getDraftsList(String selectedYear) async {
    try {
      if (isFetching) return;
      isFetching = true;
      List<EnvelopeDataEntity> draftsSecondPage = [];

      state = state.copyWith(isLoading: true);
      final draftsFirstPage =
          await _getDraftsUsecase.call(10, _currentPage, selectedYear);
      if (draftsFirstPage.isNotEmpty) {
        draftsSecondPage =
            await _getDraftsUsecase.call(10, _currentPage + 1, selectedYear);
      }

      final getDraftsList = [...draftsFirstPage, ...draftsSecondPage];

      if (getDraftsList.isNotEmpty) {
        state = state.copyWith(
            isLoading: false,
            entitiesList: [...?state.entitiesList, ...getDraftsList]);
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
