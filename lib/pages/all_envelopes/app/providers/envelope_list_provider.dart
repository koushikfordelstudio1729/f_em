import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_count_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/filter_bottom_sheet_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/filter_count_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/filter_date_notifier.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/state_notifier_envelopes.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/completed_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/declined_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/drafts_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/envelope_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/need_your_signature_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/need_your_signature_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/purged_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/purged_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/recalled_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/recalled_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/waiting_for_others_list_state.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/viewmodels/waitingfor_others_list_viewmodel.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/views/widgets/common_widgets/filter_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/bulk_sign_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_all_envelopes_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_completed_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_declined_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_drafts_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_inactive_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_inactivelist_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_purged_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_recalled_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_voided_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_waitingforothers_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/getpurged_list_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/data/datasources/home_page_remote_datasource.dart';
import 'package:em_signer_flutter/pages/home_page/data/repositories/home_page_repository_impl.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';
import '../../domain/usecases/bulk_esign_usecase.dart';
import '../../domain/usecases/get_need_your_signature_usecase.dart';
import '../viewmodels/completed_list_state.dart';
import '../viewmodels/declined_list_state.dart';
import '../viewmodels/drafts_list_state.dart';
import '../viewmodels/envelope_list_viewmodel.dart';
import '../viewmodels/inactive_list_viewmodel.dart';
import '../viewmodels/inactive_state.dart';
import '../viewmodels/voided_list_state.dart';
import '../viewmodels/voided_listview_model.dart';

//final statusProvider = StateProvider<String>((ref) => "All envelopes");

final statusProvider = StateNotifierProvider<StatusNotifier, String>((ref) {
  return StatusNotifier();
});

final envelopesDataSourceProvider = Provider<HomePageRemoteDatasource>((ref) {
  return HomePageRemoteDatasource(
      ref.read(dioClientProvider), ref.read(errorHandlerProvider));
});

final envelopeDataRepositoryProvider = Provider<HomePageRepository>((ref) {
  return HomePageRepositoryImpl(ref.read(envelopesDataSourceProvider));
});

final listAllEnvelopesprovider = Provider<GetAllEnvelopesUsecase>((ref) {
  return GetAllEnvelopesUsecase(ref.read(envelopeDataRepositoryProvider));
});

final listNeedYourSignatureProvider =
    Provider<GetNeedYourSignatureUsecase>((ref) {
  return GetNeedYourSignatureUsecase(ref.read(envelopeDataRepositoryProvider));
});
final listWaitingForOthersProvider =
    Provider<GetWaitingforothersUsecase>((ref) {
  return GetWaitingforothersUsecase(ref.read(envelopeDataRepositoryProvider));
});
final listcompletedProvider = Provider<GetCompletedUsecase>((ref) {
  return GetCompletedUsecase(ref.read(envelopeDataRepositoryProvider));
});
final listinactiveProvider = Provider<GetInactivelistUsecase>((ref) {
  return GetInactivelistUsecase(ref.read(envelopeDataRepositoryProvider));
});
final listvoidedProvider = Provider<GetVoidedUsecase>((ref) {
  return GetVoidedUsecase(ref.read(envelopeDataRepositoryProvider));
});
final listPurgedProvider = Provider<GetpurgedListUsecase>((ref) {
  return GetpurgedListUsecase(ref.read(envelopeDataRepositoryProvider));
});
final listRecalledProvider = Provider<GetRecalledUsecase>((ref) {
  return GetRecalledUsecase(ref.read(envelopeDataRepositoryProvider));
});

final listDeclinedProvider = Provider<GetDeclinedUsecase>((ref) {
  return GetDeclinedUsecase(ref.read(envelopeDataRepositoryProvider));
});
final listDraftsProvider = Provider<GetDraftsUsecase>((ref) {
  return GetDraftsUsecase(ref.read(envelopeDataRepositoryProvider));
});

final listInactivesProvider = Provider<GetInactiveUsecase>((ref) {
  return GetInactiveUsecase(ref.read(envelopeDataRepositoryProvider));
});

final headerUpdateProvider =
    StateProvider<String?>((ref) => ref.read(selectedYearProvider));
final needYourSignatureListProvider = StateNotifierProvider<
    NeedYourSignatureListViewmodel, NeedYourSignatureListState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final getNeedYourSignatureUseCase = ref.read(listNeedYourSignatureProvider);
  final bulkSignUsecase = ref.read(bulkSignUsecaseProvider);
  final bulkeSignUsecase = ref.read(bulkeSignUsecaseProvider);
  return NeedYourSignatureListViewmodel(
      getNeedYourSignatureUseCase, selectedyear!,bulkSignUsecase, bulkeSignUsecase);
});

final waitingforOthersListProvider = StateNotifierProvider<
    WaitingforOthersListViewModel, WaitingforothersListState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final getWaitingforOthersUsecase = ref.read(listWaitingForOthersProvider);
  return WaitingforOthersListViewModel(
      getWaitingforOthersUsecase, selectedyear!);
});

final allEnvelopesListProvider =
    StateNotifierProvider<AllEnvelopeListViewmodel, EnvelopeListState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final getAllEnvelopesUsecase = ref.read(listAllEnvelopesprovider);
  final status = ref.read(statusProvider); // Watch the status provider
  final completedListViewmodel = ref.read(completedListProvider.notifier);
  final declinedListViewmodel = ref.read(declinedListProvider.notifier);
  final recalledListViewModel = ref.read(recalledListProvider.notifier);
  final inactiveListViewModel  = ref.read(inactiveListProvider.notifier);
  return AllEnvelopeListViewmodel(
      getAllEnvelopesUsecase,
      completedListViewmodel,
      declinedListViewmodel,
      recalledListViewModel,
      status,
      selectedyear!,
      inactiveListViewModel,
      
      );
});

final completedListProvider =
    StateNotifierProvider<CompletedListViewmodel, CompletedListState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final getCompletedUsecase = ref.read(listcompletedProvider);
  //final docOwner = ref.watch(initiatedByTextProvider);
  return CompletedListViewmodel(getCompletedUsecase, selectedyear!);
});
final inactiveListProvider =
    StateNotifierProvider<InactiveListViewmodel, InactiveState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final inactiveUseCase = ref.read(listinactiveProvider);
  return InactiveListViewmodel(inactiveUseCase, selectedyear!);
});
final purgedListProvider =
    StateNotifierProvider<PurgedListViewmodel, PurgedListState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final purgedUsecase = ref.read(listPurgedProvider);
  return PurgedListViewmodel(purgedUsecase, selectedyear!);
});
final declinedListProvider =
    StateNotifierProvider<DeclinedListViewmodel, DeclinedListState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final getDeclinedUsecase = ref.read(listDeclinedProvider);
  return DeclinedListViewmodel(getDeclinedUsecase, selectedyear!);
});
final voidedListProvider =
    StateNotifierProvider<VoidedListviewModel, VoidedListState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final getVoidedListUsecase = ref.read(listvoidedProvider);
  return VoidedListviewModel(getVoidedListUsecase, selectedyear!);
});

final draftsListProvider =
    StateNotifierProvider<DraftsListViewmodel, DraftsListState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final getDraftsEnvelopesUsecase = ref.read(listDraftsProvider);
  return DraftsListViewmodel(getDraftsEnvelopesUsecase, selectedyear!);
});

final recalledListProvider =
    StateNotifierProvider<RecalledListViewmodel, RecalledListState>((ref) {
  final selectedyear = ref.read(selectedYearProvider);
  final getRecalledEnvelopesUsecase = ref.read(listRecalledProvider);
  return RecalledListViewmodel(getRecalledEnvelopesUsecase, selectedyear!);
});
final bulkeSignUsecaseProvider = Provider<BulkeSignUsecase>((ref){
    return BulkeSignUsecase(ref.read(envelopeDataRepositoryProvider));
});
final bulkSignUsecaseProvider =
    Provider<BulkSignUsecase>((ref) {
  return BulkSignUsecase(ref.read(envelopeDataRepositoryProvider));
});


final countProvider =
    StateNotifierProvider<CountNotifier, int>((ref) => CountNotifier());

final filterProvider =
    StateNotifierProvider<FilterNotifier, Map<String, bool>>((ref) {
  return FilterNotifier();
});

final selectedDateProvider =
    StateNotifierProvider<DateNotifier, DateTime>((ref) => DateNotifier());

final isBulkSignEnabled = StateProvider<bool>((ref) => false);

// final showDateRangeProvider = StateProvider<bool>((ref) => false);
// final fromDateProvider = StateProvider<DateTime?>((ref) => null);
// final toDateProvider = StateProvider<DateTime?>((ref) => null);

// final fromDateTextProvider = StateProvider<String?>((ref) => "Select From Date");
// final toDateTextProvider = StateProvider<String?>((ref) => "Select To Date");
//final initiatedByTextProvider = StateProvider<String>((ref) => "");
