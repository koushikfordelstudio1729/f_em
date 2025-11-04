import 'package:em_signer_flutter/commons/components/envelope/app/viewmodel/envelope_state.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/viewmodel/envelope_viewmodel.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/datasource/envelope_datasource.dart';
import 'package:em_signer_flutter/commons/components/envelope/data/repositories/envelope_repository_impl.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/repositories/envelope_repository.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/document_upload_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/get_filedata_by_documentid_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/initiate_online_flexi_form_for_v2_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/initiate_online_flexi_form_for_v3_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/intitate_envelope_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/domain/usecases/save_as_drafts_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_drafts_data_by_id_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final globalEnvelopeProvider =
    StateNotifierProvider<GlobalEnvelopeViewModel, GlobalEnvelopeState>((ref) {
  // ref.listen(providerStateProvider, (_, __) {});
  return GlobalEnvelopeViewModel(
    ref.read(intitateEnvelopeUsecaseProvider),
    ref.read(documentUploadUsecaseProvider),
    ref.read(initiateOnlineFlexiFormForV2UsecaseProvider),
    ref.read(initiateOnlineFlexiFormForV3UsecaseProvider),
    // ref.watch(locationServiceProvider),
    ref.watch(saveAsDraftsUsecaseProvider),
    ref.watch(getFiledataByDocumentidUsecaseProvider),
    ref.watch(getDraftsDataByIdUsecaseProvider),
    ref.read(stateDatasourceProvider),
  );
})
      ..registerProvider();

final initiateOnlineFlexiFormForV2UsecaseProvider =
    Provider<InitiateOnlineFlexiFormForV2Usecase>((ref) {
  return InitiateOnlineFlexiFormForV2Usecase(
      ref.read(envelopeRepositoryProvider));
});

final initiateOnlineFlexiFormForV3UsecaseProvider =
    Provider<InitiateOnlineFlexiFormForV3Usecase>((ref) {
  return InitiateOnlineFlexiFormForV3Usecase(
      ref.read(envelopeRepositoryProvider));
});

final documentUploadUsecaseProvider = Provider<DocumentUploadUsecase>((ref) {
  return DocumentUploadUsecase(ref.read(envelopeRepositoryProvider));
});

final intitateEnvelopeUsecaseProvider =
    Provider<IntitateEnvelopeUsecase>((ref) {
  return IntitateEnvelopeUsecase(ref.read(envelopeRepositoryProvider));
});

final saveAsDraftsUsecaseProvider = Provider<SaveAsDraftsUsecase>((ref) {
  return SaveAsDraftsUsecase(ref.read(envelopeRepositoryProvider));
});

final getFiledataByDocumentidUsecaseProvider =
    Provider<GetFiledataByDocumentidUsecase>((ref) {
  return GetFiledataByDocumentidUsecase(ref.read(envelopeRepositoryProvider));
});

final getDraftsDataByIdUsecaseProvider =
    Provider<GetDraftsDataByIdUsecase>((ref) {
  return GetDraftsDataByIdUsecase(ref.read(homePageRepositoryProvider));
});

final envelopeRepositoryProvider = Provider<GlobalEnvelopeRepository>((ref) {
  return GlobalEnvelopeRepositoryImpl(ref.read(envelopeDatasourceProvider));
});

final envelopeDatasourceProvider = Provider<GlobalEnvelopeDatasource>((ref) {
  return GlobalEnvelopeDatasource(
    ref.read(dioClientProvider),
    ref.read(errorHandlerProvider),
  );
});

final stateDatasourceProvider = Provider<GlobalEnvelopeDatasource>((ref) {
  return GlobalEnvelopeDatasource(
    ref.read(dioClientProvider),
    ref.read(errorHandlerProvider),
  );
});
