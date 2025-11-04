import 'package:em_signer_flutter/commons/components/add_signature/domain/usecases/get_sign_status_for_v2_usecase.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope_details_form/app/providers/envelope_details_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/providers/doc_initiation_page_provider.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/template_page/app/viewmodels/template_page_state.dart';
import 'package:em_signer_flutter/pages/template_page/app/viewmodels/template_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/template_page/data/datasources/template_datasource.dart';
import 'package:em_signer_flutter/pages/template_page/data/repositories/template_repositories_impl.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/get_flexiform_template_controls_by_id_usecase.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/get_flexiform_template_details_by_id_usecase.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/get_templates_usecase.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/initiate_flexiform_template_usecase.dart';
import 'package:em_signer_flutter/pages/template_page/domain/usecases/initiate_form_template_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final templateDatasourceProvider = Provider<TemplateDatasource>((ref) {
  return TemplateDatasource(
      ref.read(dioClientProvider), ref.read(errorHandlerProvider));
});

final templateRepositoryProvider = Provider((ref) {
  return TemplateRepositoryImpl(ref.read(templateDatasourceProvider));
});

final getTemplatesUsecaseProvider = Provider<GetTemplatesUseCase>((ref) {
  return GetTemplatesUseCase(ref.read(templateRepositoryProvider));
});

final getFlexiformTemplateControlsById =
    Provider<GetFlexiformTemplateControlsByIdUsecase>((ref) {
  return GetFlexiformTemplateControlsByIdUsecase(
      ref.read(templateRepositoryProvider));
});

final getFlexiformTemplateDetailsById =
    Provider<GetFlexiformTemplateDetailsByIdUsecase>((ref) {
  return GetFlexiformTemplateDetailsByIdUsecase(
      ref.read(templateRepositoryProvider));
})
      ..registerProvider();

final initiateFlexiFormTemplateUsecaseProvider =
    Provider<InitiateFlexiformTemplateUsecase>((ref) {
  return InitiateFlexiformTemplateUsecase(ref.read(templateRepositoryProvider));
});
final initiateFormTemplateUsecaseProvider =
    Provider<InitiateFormTemplateUsecase>((ref) {
  return InitiateFormTemplateUsecase(ref.read(templateRepositoryProvider));
});

final templatePageProvider =
    StateNotifierProvider<TemplatePageViewModel, TemplatePageState>((ref) {
  // ref.listen(providerStateProvider, (_, __) {});

  return TemplatePageViewModel(
    ref.read(getTemplatesUsecaseProvider),
    ref.read(getFlexiformTemplateDetailsById),
    ref.read(getFlexiformTemplateControlsById),
    ref.read(getAllSignersUsecaseProvider),
    ref.read(initiateFlexiFormTemplateUsecaseProvider),
    ref.read(locationServiceProvider),
    ref.read(notificationServiceProvider),
    ref.read(documentUploadUsecaseProvider),
    ref.read(initiateFormTemplateUsecaseProvider),
    ref.watch(checkReferenceNumberUsecaseProvider),
    ref.read(getsignStatusForV2UsecaseProvider),
  );
})
      ..registerProvider();
