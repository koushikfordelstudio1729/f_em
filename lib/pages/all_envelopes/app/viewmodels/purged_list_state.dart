import '../../domain/entities/envelope_data_entity.dart';

class PurgedListState {
  final bool isLoading;
  final List<EnvelopeDataEntity>  entitiesList;

  PurgedListState({
    this.isLoading = true,
    this.entitiesList=const [],
  });

   bool get isEmpty => entitiesList.isEmpty;

  PurgedListState copyWith({
    final isLoading,
    final List<EnvelopeDataEntity>? entitiesList,
  }){
    return PurgedListState(
        isLoading: isLoading ?? this.isLoading,
        entitiesList: entitiesList ?? this.entitiesList,
    );
  }
}