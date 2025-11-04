import '../entities/document_details_entity.dart';
import '../entities/drafts_details_entity.dart';

abstract class DocumentDetailsRepository {
  Future<DocumentDetailsEntity> getDocumentDetials(int workflowId);
  Future<DraftsDetailsEntity> getDraftDocumentDetails(int documentId);
}