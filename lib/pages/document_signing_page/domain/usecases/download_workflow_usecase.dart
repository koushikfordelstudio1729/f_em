import 'package:em_signer_flutter/pages/document_signing_page/domain/entities/pdf_file_entity.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/repositories/document_signing_repository.dart';

class DownloadWorkflowUsecase {
  final DocumentSigningRepository _repository;

  DownloadWorkflowUsecase(this._repository);

  Future<List<PdfFileEntity>> call(int documentId) async {
    return await _repository.getPdfFiles(documentId);
  }
}
