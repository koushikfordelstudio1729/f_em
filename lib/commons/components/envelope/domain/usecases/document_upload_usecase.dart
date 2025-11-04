import 'package:em_signer_flutter/commons/components/envelope/data/models/document_upload_dto.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/entities/uploaded_document_entity.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/repositories/envelope_repository.dart';

class DocumentUploadUsecase {
  final GlobalEnvelopeRepository _envelopeRepository;

  DocumentUploadUsecase(this._envelopeRepository);

  Future<List<UploadedDocumentEntity>> call(
      List<DocumentUploadDto> documentUploadDtos) async {
    final response =
        await _envelopeRepository.uploadDocuments(documentUploadDtos);
    print(response);
    return response;
  }
}
