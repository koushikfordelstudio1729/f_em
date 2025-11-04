import 'package:em_signer_flutter/commons/components/envelope/domain/entities/file_data_entity.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/repositories/envelope_repository.dart';

class GetFiledataByDocumentidUsecase {
  final GlobalEnvelopeRepository _envelopeRepository;

  GetFiledataByDocumentidUsecase(this._envelopeRepository);

  Future<List<FileDataModel>> call(int documentId) async {
    return _envelopeRepository.getFileDataByDocumentId(documentId);
  }
}
