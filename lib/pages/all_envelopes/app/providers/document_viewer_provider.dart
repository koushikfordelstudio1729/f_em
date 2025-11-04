import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/document_details_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/document_details_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/datasources/document_viewer_data_source.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/document_details_usecase.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/document_details_impl.dart';
import '../../domain/repositories/document_details_repository.dart';

final documentDetailsSourceProvider  = Provider<DocumentViewerDataSource>((ref){
    return DocumentViewerDataSource(ref.read(dioClientProvider), ref.read(errorHandlerProvider));
});

final documentDetailsRepositoryProvider = Provider<DocumentDetailsRepository>((ref){
    return DocumentDetailsRepositoryImpl(ref.read(documentDetailsSourceProvider));
});

final getDocumentDetailsUsecaseProvider = Provider<DocumentDetailsUsecase>((ref){
  return DocumentDetailsUsecase(ref.read(documentDetailsRepositoryProvider));
});

final documentDetailsProvider   = StateNotifierProvider.family<DocumentDetailsViewmodel, DocumentDetailsState, String>((ref, workflowId){

  final documentDetailsUsecase = ref.read(getDocumentDetailsUsecaseProvider);
  return DocumentDetailsViewmodel(
    documentDetailsUsecase,
    workflowId
  );

});
