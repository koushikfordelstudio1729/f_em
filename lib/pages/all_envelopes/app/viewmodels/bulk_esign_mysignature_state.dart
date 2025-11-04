import '../../domain/entities/bulk_eign_my_signature_entity.dart';

class BulkEsignMysignatureState {

  final bool isLoading;
  final BulkeSignMySignatureResponseEntity? entity;

  BulkEsignMysignatureState({
    this.isLoading = false,
    this.entity,
  });
  BulkEsignMysignatureState copyWith({
      final isLoading,
      final entity,
  }){
    return BulkEsignMysignatureState(isLoading: isLoading ?? isLoading, entity: entity ?? entity);
  }
  
  
}