import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';

class InactiveState {
  final bool isLoading;
  final List<EnvelopeDataEntity>? entitiesList;
  
  InactiveState({
    this.isLoading= true,
    this.entitiesList =const [],
  });

  bool get isEmpty => entitiesList!.isEmpty;

  InactiveState copyWith({
    final isLoading,
    final List<EnvelopeDataEntity>? entitiesList,
  }){
    return InactiveState(
      isLoading: isLoading?? this.isLoading,
      entitiesList: entitiesList ?? this.entitiesList,
    );
  }
}