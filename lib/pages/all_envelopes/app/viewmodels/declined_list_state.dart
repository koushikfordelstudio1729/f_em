import '../../domain/entities/envelope_data_entity.dart';

class DeclinedListState {
  final bool isLoading;
  final List<EnvelopeDataEntity> entitiesList;

  DeclinedListState({
    this.isLoading = true,
    this.entitiesList = const [],
  });

  bool get isEmpty => entitiesList.isEmpty;

  DeclinedListState copyWith({
    final isLoading,
    final List<EnvelopeDataEntity>? entitiesList,
  }){
    return DeclinedListState(
      isLoading: isLoading ?? this.isLoading,
      entitiesList: entitiesList ?? this.entitiesList,
    );
  }
}