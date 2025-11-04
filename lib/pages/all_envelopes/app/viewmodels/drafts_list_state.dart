import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';

class DraftsListState{
  final bool isLoading;
  final List<EnvelopeDataEntity>? entitiesList;
  

  DraftsListState({
    this.isLoading = true,
    this.entitiesList = const [],
    
  });
  bool get isEmpty => entitiesList!.isEmpty;

  DraftsListState copyWith({
    final isLoading,
    final List<EnvelopeDataEntity>? entitiesList,
  }){
    return DraftsListState(
        isLoading: isLoading ?? this.isLoading,
        entitiesList: entitiesList ?? this.entitiesList,

    );
  }

}