
import '../../domain/entities/envelope_data_entity.dart';

class WaitingforothersListState {

 final bool isLoading;
 final List<EnvelopeDataEntity> entitiesList;


 WaitingforothersListState({
  this.isLoading = true,
  this.entitiesList=const [],
 });

  bool get isEmpty => entitiesList.isEmpty;

 WaitingforothersListState copyWith({
  final isLoading,
  final List<EnvelopeDataEntity>? entitiesList,
  final isEmpty,

 }){
  return WaitingforothersListState(
    isLoading: isLoading ?? this.isLoading,
    entitiesList: entitiesList ?? this.entitiesList
  );

 }

}