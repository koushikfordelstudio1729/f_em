import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/all_envelope_data_entity.dart';

// class EnvelopeListState {
//   final bool isLoading;
//   final List<AllEnvelopeDataEntity>? allentitiesList;
//   final bool isEmpty;

//   EnvelopeListState({
//     this.isLoading = true,
//     this.allentitiesList,
//     this.isEmpty= false,
//   });

//   EnvelopeListState copyWith({
//      final List<AllEnvelopeDataEntity>? allentitiesList,
//      final isLoading,
//      final isEmpty,
//   }){
//       return EnvelopeListState(
//         isLoading: isLoading ?? this.isLoading,
//         allentitiesList: allentitiesList ?? this.allentitiesList,
//         isEmpty: isEmpty ?? this.isEmpty,
//       );
//   }
// }

class EnvelopeListState {
  final bool isLoading;
  final List<AllEnvelopeDataEntity>
      allentitiesList; // Name with camelCase (e.g. - allEntitiesList)

  // Remove `isEmpty` as a field and make it a computed property instead.
  EnvelopeListState({
    this.isLoading = true,
    this.allentitiesList = const [],
  });

  // Computed property for `isEmpty`.
  bool get isEmpty => allentitiesList.isEmpty;

  EnvelopeListState copyWith({
    bool? isLoading,
    List<AllEnvelopeDataEntity>? allentitiesList,
  }) {
    return EnvelopeListState(
      isLoading: isLoading ?? this.isLoading,
      allentitiesList: allentitiesList ?? this.allentitiesList,
    );
  }
}
