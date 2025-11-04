import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/components/envelope_details_form/app/providers/envelope_details_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_state_notifier.dart';
import 'package:em_signer_flutter/commons/utils/services/auth_notifier.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/viewmodels/doc_initiation_page_state.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/app/viewmodels/doc_intiation_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/data/datasources/doc_initiation_datasource.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/data/repositories/doc_initiation_repository_impl.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/repositories/doc_initiation_repository.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/usecases/add_external_participant_usecase.dart';
import 'package:em_signer_flutter/pages/doc_initiation_page/domain/usecases/get_all_signers_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final docInitiationPageProvider = StateNotifierProvider.autoDispose<
    DocInitiationPageViewModel, DocInitiationPageState>(
  (ref) {
    // Watch providerState to trigger recreation
    // ref.listen(providerStateProvider, (_, __) {});

    final globalEnvelopeViewModel = ref.watch(globalEnvelopeProvider.notifier);
    final checkReferenceNumberUsecase =
        ref.watch(checkReferenceNumberUsecaseProvider);
    final getAllSignersUsecase = ref.watch(getAllSignersUsecaseProvider);
    final addExternalParticipantUsecase =
        ref.watch(addExternalParticipantUsecaseProvider);
    final notificationService = ref.read(notificationServiceProvider);

    return DocInitiationPageViewModel(
      globalEnvelopeViewModel,
      checkReferenceNumberUsecase,
      getAllSignersUsecase,
      addExternalParticipantUsecase,
      notificationService,
    );
  },
)..registerProvider();

final getAllSignersUsecaseProvider = Provider<GetAllSignersUsecase>(
  (ref) {
    return GetAllSignersUsecase(
      ref.watch(docInitiationRepositoryProvider),
    );
  },
);

final addExternalParticipantUsecaseProvider =
    Provider<AddExternalParticipantUsecase>((ref) {
  return AddExternalParticipantUsecase(
    ref.watch(docInitiationRepositoryProvider),
  );
});

final docInitiationRepositoryProvider = Provider<DocInitiationRepository>(
  (ref) {
    return DocInitiationRepositoryImpl(
      ref.watch(docInitDatasourceProvider),
      currentUserName: ref.watch(authProvider.notifier).currentUser?.name,
    );
  },
);

final docInitDatasourceProvider = Provider<DocInitiationDatasource>(
  (ref) {
    return DocInitiationDatasource(
      ref.watch(dioClientProvider),
      ref.watch(errorHandlerProvider),
    );
  },
);
