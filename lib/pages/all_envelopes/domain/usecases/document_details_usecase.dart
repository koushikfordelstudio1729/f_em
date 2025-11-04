import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/document_details_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/document_details_repository.dart';

import '../entities/drafts_details_entity.dart';

class DocumentDetailsUsecase {

  DocumentDetailsRepository _repository;

  DocumentDetailsUsecase(this._repository);

  Future<DocumentDetailsEntity> call(int workflowId) async{
    return _repository.getDocumentDetials(workflowId);
  }

  Future<DraftsDetailsEntity> callDocument(int documentId) async{
    return _repository.getDraftDocumentDetails(documentId);
  }
}