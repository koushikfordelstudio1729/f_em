import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:em_signer_flutter/commons/domain/usecases/get_user_profile_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/data_repository_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/local_storage_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/services/connectivity_service.dart';
import 'package:em_signer_flutter/pages/all_envelopes/app/providers/envelope_count_provider.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_waitingforothers_summary_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/home_page_state.dart';
import 'package:em_signer_flutter/pages/home_page/app/viewmodels/home_page_viewmodel.dart';
import 'package:em_signer_flutter/pages/home_page/data/datasources/home_page_remote_datasource.dart';
import 'package:em_signer_flutter/pages/home_page/data/repositories/home_page_repository_impl.dart';
import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_drafts_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_envelopes_to_sign_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_notifications_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_thumbnail_image_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_youtube_videolinks_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Connectivity providers
final connectivityProvider = Provider<Connectivity>((ref) => Connectivity());

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService(connectivity: ref.read(connectivityProvider));
});

// Existing providers
final homePageDatasourceProvider = Provider<HomePageRemoteDatasource>((ref) {
  return HomePageRemoteDatasource(
      ref.read(dioClientProvider), ref.read(errorHandlerProvider));
});

final homePageRepositoryProvider = Provider<HomePageRepository>((ref) {
  return HomePageRepositoryImpl(ref.read(homePageDatasourceProvider));
});

final getDraftsUsecaseProvider = Provider<GetDraftsUsecase>((ref) {
  return GetDraftsUsecase(ref.read(homePageRepositoryProvider));
});

final getEnvelopesToSignUsecaseProvider =
    Provider<GetEnvelopesToSignUsecase>((ref) {
  return GetEnvelopesToSignUsecase(ref.read(homePageRepositoryProvider));
});

final getEnvelopesWaitingforOthersSummaryCountProvider =
    Provider<GetWaitingforothersSummaryUsecase>((ref) {
  return GetWaitingforothersSummaryUsecase(
      ref.read(envelopeDataRepositoryProvider));
});

final getNotificationsUsecaseProvider =
    Provider<GetNotificationsUsecase>((ref) {
  return GetNotificationsUsecase(ref.read(homePageRepositoryProvider));
});

final getUserProfileUsecaseProvider = Provider<GetUserProfileUsecase>((ref) {
  return GetUserProfileUsecase(ref.read(centralizedDataRepositoryProvider));
});

final thumbnailImageUsecaseProvider = Provider<GetThumbnailImageUsecase>((ref) {
  return GetThumbnailImageUsecase(ref.read(homePageRepositoryProvider));
});

final knowMoreAboutemSignerUsecaseProvider = Provider<GetYoutubeVideolinksUsecase>((ref) {
  return GetYoutubeVideolinksUsecase(ref.read(homePageRepositoryProvider));
});

// Updated HomePage Provider with connectivity service
final homePageProvider =
    StateNotifierProvider<HomePageViewModel, HomePageState>((ref) {
  final getEnvelopesToSignUsecase =
      ref.watch(getEnvelopesToSignUsecaseProvider);
    final knowMoreAboutemSignerUsecase =
      ref.watch(knowMoreAboutemSignerUsecaseProvider);

  final getDraftsUsecase = ref.watch(getDraftsUsecaseProvider);
  final getNotificationsUsecase = ref.watch(getNotificationsUsecaseProvider);
  final getEnvelopesWaitingforOthersSummaryCount =
      ref.watch(getEnvelopesWaitingforOthersSummaryCountProvider);

  final localStorageService = ref.watch(localStorageServiceProvider);
  final getUserProfileUsecase = ref.watch(getUserProfileUsecaseProvider);
  final connectivityService = ref.watch(connectivityServiceProvider);
  final notificationService = ref.watch(notificationServiceProvider);
  final getThumbnailImageUsecase = ref.watch(thumbnailImageUsecaseProvider);

  return HomePageViewModel(
    getEnvelopesToSignUsecase,
    getDraftsUsecase,
    getNotificationsUsecase,
    getEnvelopesWaitingforOthersSummaryCount,
    localStorageService,
    getUserProfileUsecase,
    connectivityService,
    notificationService,
    getThumbnailImageUsecase,
    ref.read(getNeedYourSignatureSummaryUsecaseProvider),
    ref.read(getDraftsEnvelopesSummaryUseCaseProvider),
    // ref.read(locationServiceProvider),
    knowMoreAboutemSignerUsecase,
  );
})
      ..registerProvider();
