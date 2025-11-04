import 'package:em_signer_flutter/commons/components/user_signature/app/providers/user_signature_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/viewmodels/document_signing_page_state.dart';
import 'package:em_signer_flutter/pages/document_signing_page/app/viewmodels/document_signing_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/datasources/document_signing_datasource.dart';
import 'package:em_signer_flutter/pages/document_signing_page/data/repositories/document_signing_repository_impl.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/attach_document_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/decline_workflow_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/delegate_workflow_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/download_workflow_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/e_signature_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/finish_review_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/get_controls_for_envelope_by_id_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/get_doc_logs_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/get_document_to_sign_by_id_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/get_users_for_delegate_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/initiate_e_sign_my_signature_for_v2_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/initiate_e_sign_my_signature_for_v3_usecase.dart';
import 'package:em_signer_flutter/pages/document_signing_page/domain/usecases/share_workflow_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final documentSigningPageProvider = StateNotifierProvider<
    DocumentSigningPageViewmodel, DocumentSigningPageState>(
  (ref) {
    return DocumentSigningPageViewmodel(
      ref.read(getDocumentToSignByIdUsecaseProvider),
      ref.read(getControlsForEnvelopeByIdUsecaseProvider),
      ref.read(shareWorkflowUsecaseProvider),
      ref.read(delegateWorkflowUsecase),
      ref.read(declineWorkflowUseCase),
      ref.read(getDocLogsUseCase),
      ref.read(attachDocumentUseCaseProvider),
      ref.read(notificationServiceProvider),
      ref.read(downloadWorkflowUsecase),
      ref.read(homePageVmProvider),
      ref.read(finishReviewUsecaseProvider),
      ref.read(eSignatureUsecaseProvider),
      ref.read(initiateESignMySignatureForV3UsecaseProvider),
      ref.read(initiateESignMySignatureForV2UsecaseProvider),
      ref.read(locationServiceProvider),
      ref.read(getUsersForDelegateUsecaseProvider),
    );
  },
  dependencies: [
    userSignatureProvider, // Add this line to declare the dependency
  ],
)..registerProvider();

final finishReviewUsecaseProvider = Provider((ref) {
  return FinishReviewUsecase(ref.read(documentSigningRepositoryProvider));
});

final getUsersForDelegateUsecaseProvider = Provider((ref) {
  return GetUsersForDelegateUsecase(
      ref.read(documentSigningRepositoryProvider));
});

final eSignatureUsecaseProvider = Provider((ref) {
  return ESignatureUsecase(ref.read(documentSigningRepositoryProvider));
});

final initiateESignMySignatureForV3UsecaseProvider = Provider((ref) {
  return InitiateESignMySignatureForV3Usecase(
      ref.read(documentSigningRepositoryProvider));
});

final initiateESignMySignatureForV2UsecaseProvider = Provider((ref) {
  return InitiateESignMySignatureForV2Usecase(
      ref.read(documentSigningRepositoryProvider));
});

final getControlsForEnvelopeByIdUsecaseProvider = Provider((ref) {
  return GetControlsForEnvelopeByIdUsecase(
      ref.read(documentSigningRepositoryProvider));
});

final getDocumentToSignByIdUsecaseProvider = Provider((ref) {
  return GetDocumentToSignByIdUsecase(
      ref.read(documentSigningRepositoryProvider));
});

final homePageVmProvider = Provider((ref) {
  return ref.read(homePageProvider.notifier);
});

final documentSingingDatasourceProvider = Provider((ref) {
  return DocumentSigningDatasource(
      ref.read(dioClientProvider), ref.read(errorHandlerProvider));
});

final documentSigningRepositoryProvider = Provider((ref) {
  return DocumentSigningRepositoryImpl(
      ref.read(documentSingingDatasourceProvider));
});

final shareWorkflowUsecaseProvider = Provider((ref) {
  return ShareWorkflowUsecase(ref.read(documentSigningRepositoryProvider));
});

final attachDocumentUseCaseProvider = Provider((ref) {
  return AttachDocumentUseCase(ref.read(documentSigningRepositoryProvider));
});

final declineWorkflowUseCase = Provider((ref) {
  return DeclineWorkflowUseCase(ref.read(documentSigningRepositoryProvider));
});

final delegateWorkflowUsecase = Provider((ref) {
  return DelegateWorkflowUsecase(ref.read(documentSigningRepositoryProvider));
});

final getDocLogsUseCase = Provider((ref) {
  return GetDocLogsUseCase(ref.read(documentSigningRepositoryProvider));
});

final downloadWorkflowUsecase = Provider((ref) {
  return DownloadWorkflowUsecase(ref.read(documentSigningRepositoryProvider));
});


final docLogheaderUpdateProvider = StateProvider<String?>((ref) => ref.read(docLogselectedYearProvider));

final docLogselectedYearProvider = StateProvider<String?>((ref) => DateTime.now().year.toString());