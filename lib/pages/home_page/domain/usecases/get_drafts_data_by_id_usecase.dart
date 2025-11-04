// getDraftsData

import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_control_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';

class GetDraftsDataByIdUsecase {
  final HomePageRepository _repository;

  GetDraftsDataByIdUsecase(this._repository);

  Future<List<SigningControlEntity>> call(int documentId) async {
    return _repository.getDraftsDataByDocumentId(documentId);
  }
}
