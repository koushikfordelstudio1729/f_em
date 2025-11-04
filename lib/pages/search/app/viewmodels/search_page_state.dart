import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';

class SearchPageState {
  final String searchQuery;
  final bool isLoading;
  final List<EnvelopeDataEntity> envelopes;
  final List<EnvelopeDataEntity> filteredEnvelopes;

  const SearchPageState({
    this.searchQuery = '',
    this.isLoading = false,
    this.envelopes = const [],
    this.filteredEnvelopes = const [],
  });

  SearchPageState copyWith({
    String? searchQuery,
    bool? isLoading,
    List<EnvelopeDataEntity>? envelopes,
    List<EnvelopeDataEntity>? filteredEnvelopes,
  }) {
    return SearchPageState(
      searchQuery: searchQuery ?? this.searchQuery,
      isLoading: isLoading ?? this.isLoading,
      envelopes: envelopes ?? this.envelopes,
      filteredEnvelopes: filteredEnvelopes ?? this.filteredEnvelopes,
    );
  }
}
