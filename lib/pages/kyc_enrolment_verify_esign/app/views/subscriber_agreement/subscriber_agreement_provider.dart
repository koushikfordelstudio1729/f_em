import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/navigation_service_provider.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/data/datasources/subscriber_agreement_datasource.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/data/repositories/subscriber_agreement_repository_impl.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/usecases/Get_subscriber_agreement_usecase.dart';
import 'package:em_signer_flutter/pages/applicant_application_page/domain/usecases/submit_subscriber_agreement_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'subscriber_agreement_viewmodel.dart';
import 'subscriber_agreement_state.dart';

final subscriberAgreementDataSourceProvider = Provider((ref) {
    final errorHandler = ref.read(errorHandlerProvider);
  final dioClient = ref.read(dioClientProvider);
  return SubscriberAgreementRemoteDataSource(dioClient, errorHandler);
});

final subscriberAgreementRepositoryProvider = Provider((ref) {
  return SubscriberAgreementRepositoryImpl(
    dataSource: ref.read(subscriberAgreementDataSourceProvider));
});

final getSubscriberAgreementUseCaseProvider = Provider((ref) {
  return GetSubscriberAgreementUseCase(
    repository: ref.read(subscriberAgreementRepositoryProvider),
  );
});

final submitSubscriberAgreementUseCaseProvider = Provider((ref) {
  return SubmitSubscriberAgreementUsecase(
    ref.read(subscriberAgreementRepositoryProvider),
  );
});

final navigaitonProvider = Provider((ref) {
  return ref.watch(navigationServiceProvider);
});

final subscriberAgreementViewmodelProvider =
    StateNotifierProvider<SubscriberAgreementViewmodel, SubscriberAgreementState>(
  (ref) {
    final getAgreementUseCase = ref.read(getSubscriberAgreementUseCaseProvider);
    final submitAgreementUseCase = ref.read(submitSubscriberAgreementUseCaseProvider);
    final navigationService = ref.read(navigaitonProvider);
    return SubscriberAgreementViewmodel(
      getAgreementUseCase,
      submitAgreementUseCase,
      navigationService,
      ref
    );
  },
);