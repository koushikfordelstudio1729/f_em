import 'package:em_signer_flutter/pages/all_envelopes/app/providers/download_workflow_documents_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/other_actions_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/signing_order_page_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/signing_order_viemodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/repositories/other_actions_repository_impl.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/signing_order_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';



final signingOrderPageProvider = StateNotifierProvider<SigningOrderViemodel,SigningOrderPageState>((ref)
{
  int workFlowId = ref.read(workflowIdProvider);
  final signingOrderUsecase = ref.read(signingOrderUsecaseProvider);
    return SigningOrderViemodel(signingOrderUsecase,workFlowId);
}
  
);
final signingOrderUsecaseProvider = Provider((ref){
  return SigningOrderUsecase(OtherActionsRepositoryImpl(ref.read(otherActionsDataSourceProvider)));
});
   