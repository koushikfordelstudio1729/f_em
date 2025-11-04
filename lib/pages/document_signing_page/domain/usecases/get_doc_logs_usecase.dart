import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/document_log_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class GetDocLogsUseCase {
  final DocumentSigningRepository _repository;

  GetDocLogsUseCase(this._repository);

  Future<List<DocumentLogEntity>> call(String documentId, String year) async {
    final docLog=await _repository.getDocLogs(documentId,year);
    return docLog;
  }
}
