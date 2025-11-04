import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/common_response_entity.dart';

class ShareEnevelopeState {
  final bool isLoading;
  final CommonResponseEntity? entity;
  ShareEnevelopeState({
    this.isLoading = false,
    this.entity,
  });

  ShareEnevelopeState copyWith({
    final isLoading,
    final entity,


  }){
    return ShareEnevelopeState(
      isLoading: isLoading ?? this.isLoading,
      entity: entity?? this.entity,
    );
  }

}