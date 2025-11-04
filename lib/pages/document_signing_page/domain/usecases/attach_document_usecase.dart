import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class AttachDocumentUseCase {
  final DocumentSigningRepository _repository;

  AttachDocumentUseCase(this._repository);

  Future<void> call(String attachmentName, String base64FileData,
      String parentDocumentID) async {
    await _repository.attachDocument(
        attachmentName, base64FileData, parentDocumentID);
  }
}
