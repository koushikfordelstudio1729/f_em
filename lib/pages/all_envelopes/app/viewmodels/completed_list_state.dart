import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';

class CompletedListState {
  final bool isLoading;
  final List<EnvelopeDataEntity> entitiesList;

  CompletedListState({
    this.isLoading = true,
    this.entitiesList = const [],
  });
  // Computed property for `isEmpty`.
  bool get isEmpty => entitiesList.isEmpty;

  CompletedListState copyWith({
    final  isLoading,
    final List<EnvelopeDataEntity>? entitiesList,
  }){
    return CompletedListState(
      isLoading: isLoading ?? this.isLoading,
      entitiesList: entitiesList ?? this.entitiesList,
    );
  }
}