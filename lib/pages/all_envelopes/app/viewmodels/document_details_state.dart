import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_details_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/drafts_details_entity.dart';

class DocumentDetailsState {
  final bool? isLoading;
  final DocumentDetailsEntity? entity;
  final DraftsDetailsEntity? draftsEntity;
  DocumentDetailsState({
      this.isLoading = false,
      this.entity,
      this.draftsEntity,
  });

  DocumentDetailsState copyWith({
      final isLoading,
      final entity,
      final draftsEntity,

  }){
    return DocumentDetailsState(
      isLoading: isLoading ?? this.isLoading,
      entity: entity,
      draftsEntity: draftsEntity
    );
  }

}