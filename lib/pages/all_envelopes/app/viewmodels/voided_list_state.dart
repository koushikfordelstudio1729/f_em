import '../../domain/entities/envelope_data_entity.dart';

class VoidedListState {
  final bool isLoading;
  final List<EnvelopeDataEntity>  entitiesList;

  VoidedListState({
    this.isLoading = true,
    this.entitiesList=const [],
  });

   bool get isEmpty => entitiesList.isEmpty;

  VoidedListState copyWith({
    final isLoading,
    final List<EnvelopeDataEntity>? entitiesList,
  }){
    return VoidedListState(
        isLoading: isLoading ?? this.isLoading,
        entitiesList: entitiesList ?? this.entitiesList,
    );
  }
}