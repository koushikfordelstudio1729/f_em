import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';

class RecalledListState {
  final bool isLoading;
  final List<EnvelopeDataEntity>  entitiesList;

  RecalledListState({
    this.isLoading = true,
    this.entitiesList=const [],
  });

   bool get isEmpty => entitiesList.isEmpty;

  RecalledListState copyWith({
    final isLoading,
    final List<EnvelopeDataEntity>? entitiesList,
  }){
    return RecalledListState(
        isLoading: isLoading ?? this.isLoading,
        entitiesList: entitiesList ?? this.entitiesList,
    );
  }
}