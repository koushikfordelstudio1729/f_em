import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/pages/document_preview_page/domain/entities/draggable_element_entity.dart';
// import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_control_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class GetControlsForEnvelopeByIdUsecase {
  final DocumentSigningRepository _repository;

  GetControlsForEnvelopeByIdUsecase(this._repository);

  Future<List<DraggableElementEntity>> call(
    int id, {
    required UserEntity currentUser,
    required WidgetRef ref,
    required List<int> documentIds,
    required BuildContext context,
    required int templateId,
  }) async {
    final controls = await _repository.getControlsForEnvelopebyId(
      id,
      currentUser: currentUser,
      ref: ref,
      documentIds: documentIds,
      context: context,
      templateId: templateId,
    );
    return controls;
  }
}
