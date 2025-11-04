import 'package:flutter_riverpod/flutter_riverpod.dart';

// Define the state for the search functionality
class SearchState {
  final String searchQuery;

  SearchState({this.searchQuery = ''});

  // A method to copy the state with a new search query
  SearchState copyWith({String? searchQuery}) {
    return SearchState(searchQuery: searchQuery ?? this.searchQuery);
  }
}

// Create a StateNotifier for managing the search query state
class SearchNotifier extends StateNotifier<SearchState> {
  SearchNotifier() : super(SearchState());

  // Update the search query
  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }

  // Reset the search query
  void resetSearch() {
    state = state.copyWith(searchQuery: '');
  }
}

// Define the searchProvider using StateNotifierProvider
final searchProvider = StateNotifierProvider<SearchNotifier, SearchState>((ref) {
  return SearchNotifier();
});
