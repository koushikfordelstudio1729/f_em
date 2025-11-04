import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/signing_envelope_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class GetDocumentToSignByIdUsecase {
  final DocumentSigningRepository _repository;

  GetDocumentToSignByIdUsecase(this._repository);

  Future<SigningEnvelopeEntity> call(int id) async {
    final envelope = await _repository.getDocumentToSignById(id);
    print(envelope.documents);
    return envelope;
  }
}
