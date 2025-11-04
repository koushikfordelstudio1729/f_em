import 'package:em_signer_flutter/pages/all_envelopes/data/datasources/document_viewer_data_source.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/drafts_details_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/document_details_repository.dart';

import '../../domain/entities/document_details_entity.dart';

class DocumentDetailsRepositoryImpl extends DocumentDetailsRepository{
  final DocumentViewerDataSource _dataSource;

  DocumentDetailsRepositoryImpl(this._dataSource);

  @override
  Future<DocumentDetailsEntity> getDocumentDetials(int workflowId) async{
    
      final getDocumentDetails = await _dataSource.getEnvelopeDetails(workflowId);
      return getDocumentDetails.toEntity();
    
  }

  Future<DraftsDetailsEntity> getDraftDocumentDetails(int documentId) async{
    final getDocumentDetails = await _dataSource.getDocumentDetails(documentId);
      return getDocumentDetails.toEntity();

  }

}