import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_all_envelopes_usecase.dart';
import 'package:em_signer_flutter/pages/search/app/viewmodels/search_page_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class SearchPageViewModel extends StateNotifier<SearchPageState>
    with ResettableNotifier<SearchPageState> {
  final GetAllEnvelopesUsecase _getAllEnvelopesUsecase;

  SearchPageViewModel(this._getAllEnvelopesUsecase)
      : super(const SearchPageState());

  // void updateSearchQuery(String searchQuery, WidgetRef ref) {
  //   if (searchQuery == state.searchQuery) return;

  //   state = state.copyWith(searchQuery: searchQuery);

  //   _filterEnvelopes(ref);
  // }

  void updateSearchQuery(String searchQuery, WidgetRef ref) async {
    if (searchQuery == state.searchQuery) return;

    state = state.copyWith(searchQuery: searchQuery);

    // Only proceed if query is at least 3 characters
    if (searchQuery.length < 3) {
      // Clear filtered list or show hint in UI
      state = state.copyWith(filteredEnvelopes: []);
      return;
    }

    // Call API only if envelopes haven't been fetched yet
    if (state.envelopes.isEmpty) {
      await getAllEnvelopes(ref);
    }

    _filterEnvelopes(ref);
  }

  // Future<void> goToEnvelopesSearch(WidgetRef ref, BuildContext context) async {
  //   context.pushNamed('SearchPage');
  //   await getAllEnvelopes(ref);
  // }

  Future<void> goToEnvelopesSearch(WidgetRef ref, BuildContext context) async {
    context.pushNamed('SearchPage'); // Just navigate
    // Do NOT call getAllEnvelopes here
  }

  Future<void> getAllEnvelopes(WidgetRef ref) async {
    if (state.isLoading) return;

    state = state.copyWith(isLoading: true);

    try {
      final allEnvelopesEntities = await _getAllEnvelopesUsecase.call(
          50000000, 1, DateTime.now().year.toString(), '', "", "", "", "", "");

      final envelopes = allEnvelopesEntities
          .map((envelope) => envelope.toEnvelopeDataEntity())
          .toList();

      state = state.copyWith(envelopes: envelopes);
    } catch (e) {
      print('Error fetching envelopes: $e');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  void _filterEnvelopes(WidgetRef ref) {
    print('Filtering envelopes');
    final filteredEnvelopes = state.envelopes.where((envelope) {
      return envelope.displayName!
          .toLowerCase()
          .contains(state.searchQuery.toLowerCase());
    }).toList();

    // Update state with filtered results
    state = state.copyWith(filteredEnvelopes: filteredEnvelopes);
  }

  @override
  void reset() {
    state = const SearchPageState();
  }
}
