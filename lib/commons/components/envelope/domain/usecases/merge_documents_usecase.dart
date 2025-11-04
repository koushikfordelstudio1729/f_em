import 'package:em_signer_flutter/commons/components/envelope/data/models/merge_document_request_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/repositories/envelope_repository.dart';

class MergeDocumentsUseCase {
  final GlobalEnvelopeRepository _envelopeRepository;

  MergeDocumentsUseCase(this._envelopeRepository);

  Future<String> call(MergeDocumentRequestDto mergeDocumentDto) async {
    return await _envelopeRepository.mergeDocuments(mergeDocumentDto);
  }
}
