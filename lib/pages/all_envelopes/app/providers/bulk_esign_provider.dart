import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/bulk_esign_my_signature_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/datasources/other_actions_data_source.dart';
import 'package:em_signer_flutter/pages/all_envelopes/data/repositories/bulk_esign_repository_impl.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/bulk_init_esign_mysignature_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/bulk_action_data_source.dart';
import '../viewmodels/bulk_esign_mysignature_state.dart';

final bulkActionsDataSourceProvider = Provider<BulkActionDataSource>((ref){
  return BulkActionDataSource(ref.read(dioClientProvider), ref.read(errorHandlerProvider));
});

final getbulkActionRepositoryProvider = Provider((ref){
  return BulkEsignRepositoryImpl(ref.read(bulkActionsDataSourceProvider));
});

final bulkesignProvider = Provider((ref){
  final _repository = ref.read(getbulkActionRepositoryProvider);
  return BulkInitEsignMysignatureUsecase(_repository);
});

final bulkEsignProvider = StateNotifierProvider<BulkEsignMySignatureViewmodel, BulkEsignMysignatureState>((ref){

  final getBulkeSignDatausecase = ref.read(bulkesignProvider);
  return BulkEsignMySignatureViewmodel(getBulkeSignDatausecase);

}); 

