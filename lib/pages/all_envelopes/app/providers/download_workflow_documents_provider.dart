import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/download_workflow_document_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/download_workflow_documents_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/repositories/other_actions_repository_impl.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/download_workflow_documents_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final downloadWorkflowDocumentsProvider =StateNotifierProvider<DownloadWorkflowDocumentViewmodel,DownloadWorkflowDocumentsState>((ref)
{
  final workFlowId = ref.watch(workflowIdProvider);
  final usecaseProvider = ref.read(downloadWorkflowDoucmentsUsecaseProvider);

  final documentName = ref.read(documentNameProvider);
  return DownloadWorkflowDocumentViewmodel(usecaseProvider,workFlowId,documentName);
});



final downloadWorkflowDoucmentsUsecaseProvider = Provider(
  (ref)
  {
    return DownloadWorkflowDocumentsUsecase(OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider)));
  }
);

final workflowIdProvider = StateProvider<int>((ref) =>0);
final documentNameProvider = StateProvider<String>((ref) =>'');
