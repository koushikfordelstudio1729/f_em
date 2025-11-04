
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/envelope_summary_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/repositories/dashboard_summary_repository.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_all_envelopes_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_completed_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_declined_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_drafts_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_inactive_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_need_your_signature_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_recalled_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_voided_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_waitingforothers_summary_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/envelope_data_source.dart';
import '../../data/repositories/envelope_page_repository_impl.dart';
import '../../domain/usecases/get_purged_summary_usecase.dart';
import '../viewmodels/envelope_summary_state.dart';

final envelopeDataSourceProvider  = Provider<EnvelopeDataSource>((ref){
    return EnvelopeDataSource(ref.read(dioClientProvider), ref.read(errorHandlerProvider));
});

final envelopeDataRepositoryProvider = Provider<DashboardSummaryRepository>((ref){
    return EnvelopePageRepositoryImpl(ref.read(envelopeDataSourceProvider));
});

final getNeedYourSignatureSummaryUsecaseProvider = Provider<GetNeedYourSignatureSummaryUsecase>((ref){
    return GetNeedYourSignatureSummaryUsecase(ref.read(envelopeDataRepositoryProvider));
});
final getWaitingforothersSummaryUsecaseProvider = Provider<GetWaitingforothersSummaryUsecase>((ref){
    return GetWaitingforothersSummaryUsecase(ref.read(envelopeDataRepositoryProvider));
});
final getCompletedSummaryUsecaseProvider = Provider<GetCompletedSummaryUsecase>((ref){
    return GetCompletedSummaryUsecase(ref.read(envelopeDataRepositoryProvider));
});
final getDeclinedSummaryUsecaseProvider = Provider<GetDeclinedSummaryUsecase>((ref){
    return GetDeclinedSummaryUsecase(ref.read(envelopeDataRepositoryProvider));
});
final getVoidedSummaryUsecaseProvider = Provider<GetVoidedSummaryUsecase>((ref){
    return GetVoidedSummaryUsecase(ref.read(envelopeDataRepositoryProvider));
});
final getInactiveSummaryUsecaseProvider = Provider<GetInactiveSummaryUsecase>((ref){
    return GetInactiveSummaryUsecase(ref.read(envelopeDataRepositoryProvider));
});
final getPurgedSummaryUsecaseProvider = Provider<GetPurgedSummaryUsecase>((ref){
    return GetPurgedSummaryUsecase(ref.read(envelopeDataRepositoryProvider));
});
final getRecalledSummaryUsecaseProvider = Provider<GetRecalledSummaryUsecase>((ref){
    return GetRecalledSummaryUsecase(ref.read(envelopeDataRepositoryProvider));
});
final getAllEnvelopesSummaryUsecaseProvider = Provider<GetAllEnvelopesSummaryUsecase>((ref){

  return GetAllEnvelopesSummaryUsecase(ref.read(envelopeDataRepositoryProvider));

});

final getDraftsEnvelopesSummaryUseCaseProvider = Provider<GetDraftsSummaryUsecase>((ref){
    return GetDraftsSummaryUsecase(ref.read(envelopeDataRepositoryProvider));
});

final mainheaderUpdateProvider = StateProvider<String?>((ref) => ref.read(selectedYearProvider));

final selectedYearProvider = StateProvider<String?>((ref) => DateTime.now().year.toString());

final envelopePageProvider = StateNotifierProvider<EnvelopeSummaryViewmodel, EnvelopeSummaryState>((ref){
  final selectedyear = ref.read(selectedYearProvider);
  final getEnvelopesNeedYourSignatureSummaryCount = ref.read(getNeedYourSignatureSummaryUsecaseProvider);
  final getEnvelopesWaitingforOthersSummaryCount = ref.read(getWaitingforothersSummaryUsecaseProvider);
  final getEnvelopesCompletedSummaryCount       = ref.read(getCompletedSummaryUsecaseProvider);
  final getEnvelopesPurgedSummaryCount          = ref.read(getPurgedSummaryUsecaseProvider);
  final getEnvelopesVoidedSummaryCount          = ref.read(getVoidedSummaryUsecaseProvider);
  final getEnvelopesInactiveSummaryCount        = ref.read(getInactiveSummaryUsecaseProvider);
  final getEnvelopesDeclinedSummaryCount        = ref.read(getDeclinedSummaryUsecaseProvider);
  final getEnvelopesRecalledSummaryCount        = ref.read(getRecalledSummaryUsecaseProvider);
  final getAllEnvelopesSummaryCount             = ref.read(getAllEnvelopesSummaryUsecaseProvider);
  final getDraftsEnvelopesSummaryCount          = ref.read(getDraftsEnvelopesSummaryUseCaseProvider);

    return EnvelopeSummaryViewmodel(
      getEnvelopesNeedYourSignatureSummaryCount, 
      getEnvelopesWaitingforOthersSummaryCount, 
      getEnvelopesCompletedSummaryCount, 
      getEnvelopesPurgedSummaryCount, 
      getEnvelopesInactiveSummaryCount, 
      getEnvelopesVoidedSummaryCount, 
      getEnvelopesDeclinedSummaryCount, 
      getEnvelopesRecalledSummaryCount, 
      getAllEnvelopesSummaryCount, 
      getDraftsEnvelopesSummaryCount, 
      selectedyear!);
});