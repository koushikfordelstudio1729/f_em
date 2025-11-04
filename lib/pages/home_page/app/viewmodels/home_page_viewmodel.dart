import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:em_signer_flutter/commons/components/envelope/app/providers/envelope_provider.dart';
import 'package:em_signer_flutter/commons/domain/usecases/get_user_profile_usecase.dart';
import 'package:em_signer_flutter/commons/presenters/providers/location_providers.dart';
import 'package:em_signer_flutter/commons/presenters/providers/provider_registry.dart';
import 'package:em_signer_flutter/commons/utils/open_custom_bottom_sheet.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/commons/utils/services/connectivity_service.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_drafts_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_need_your_signature_summary_usecase.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/usecases/get_waitingforothers_summary_usecase.dart';
import 'package:em_signer_flutter/pages/document_preview_page/app/providers/document_preview_page_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/views/widgets/free_trial_component.dart';
import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_drafts_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_envelopes_to_sign_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_notifications_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_thumbnail_image_usecase.dart';
import 'package:em_signer_flutter/pages/home_page/domain/usecases/get_youtube_videolinks_usecase.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'home_page_state.dart';

class HomePageViewModel extends StateNotifier<HomePageState>
    with ResettableNotifier<HomePageState> {
  final GetEnvelopesToSignUsecase _getEnvelopesToSignUsecase;
  final GetDraftsUsecase _getDraftsUsecase;
  final GetNotificationsUsecase _getNotificationsUsecase;
  final GetWaitingforothersSummaryUsecase
      _getEnvelopesWaitingforOthersSummaryCount;
  final GetNeedYourSignatureSummaryUsecase _getNeedYourSignatureSummaryUsecase;
  final GetDraftsSummaryUsecase _getDraftsSummaryUsecase;

  final CentralizedLocalStorageService localStorageService;
  final GetUserProfileUsecase _getUserProfileUsecase;
  final ConnectivityService _connectivityService;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;
  final NotificationService _notificationService;
  final GetThumbnailImageUsecase _getThumbnailImageUsecase;
  final GetYoutubeVideolinksUsecase _getYoutubeVideolinksUsecase;
  // final LocationService _locationService;

  static const String userStorageKey = 'user_profile';

  bool isFirstTimeInitialization = true;
  bool _disposed = false;

  HomePageViewModel(
      this._getEnvelopesToSignUsecase,
      this._getDraftsUsecase,
      this._getNotificationsUsecase,
      this._getEnvelopesWaitingforOthersSummaryCount,
      this.localStorageService,
      this._getUserProfileUsecase,
      this._connectivityService,
      this._notificationService,
      this._getThumbnailImageUsecase,
      this._getNeedYourSignatureSummaryUsecase,
      this._getDraftsSummaryUsecase,
      this._getYoutubeVideolinksUsecase

      // this._locationService,
      )
      : super(HomePageState()) {
    // _setupConnectivityListener();
  }

  // void _setupConnectivityListener() {
  //   _connectivitySubscription = _connectivityService
  //       .onConnectivityChanged()
  //       .listen((List<ConnectivityResult> results) {
  //     final isOffline = _connectivityService.isOfflineFromResults(results);

  //     if (!_disposed) {
  //       if (isOffline) {
  //         print('Network connection lost');
  //         state = state.copyWith(isOffline: true);
  //         _handleOfflineState();
  //       } else {
  //         print('Network connection restored');
  //         state = state.copyWith(isOffline: false);
  //         _handleOnlineState();
  //       }
  //     }
  //   }, onError: (error) {
  //     print('Connectivity error: $error');
  //   });
  // }

  void updateContext(BuildContext context) {
    state = state.copyWith(context: context);
  }

  // void _handleOfflineState() {
  //   if (_disposed) return;
  //   print('Handling offline state');

  //   if (!_disposed && state.context != null && state.context!.mounted) {
  //     _notificationService.showOfflineMessage(
  //       state.context!,
  //       onRetry: () {
  //         print('Retrying connection...');
  //         // Add any retry logic here if needed
  //       },
  //     );
  //     _isBottomSheetShowing = true;
  //   }
  // }

  // void _handleOnlineState() {
  //   if (_disposed) return;
  //   print('Handling online state');

  //   if (_isBottomSheetShowing &&
  //       state.context != null &&
  //       state.context!.mounted) {
  //     _notificationService.hideOfflineMessage(state.context!);
  //     _isBottomSheetShowing = false;
  //     reinitialize(ref);
  //   } else {
  //     reinitialize(ref);
  //   }
  // }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    _disposed = true;
    super.dispose();
  }

  @override
  void reset() {
    _connectivitySubscription?.cancel();
    // _setupConnectivityListener();
    state = HomePageState();
    isFirstTimeInitialization = true;
  }

  Future<void> initialize(WidgetRef ref) async {
    if (_disposed || !isFirstTimeInitialization) return;

    print('First time initialization');
    if (!_disposed) {
      state = state.copyWith(isHomePageInitialized: true, isInitializing: true);
    }
    isFirstTimeInitialization = false;
    await _loadData(ref);

    if (!_disposed) {
      state = state.copyWith(isInitializing: false);
    }
  }

  Future<void> reinitialize(WidgetRef ref) async {
    if (!_disposed) {
      state = state.copyWith(isInitializing: true);
    }
    print('Reinitializing HomePageState...');
    await _loadData(ref);

    if (!_disposed) {
      state = state.copyWith(isInitializing: false);
    }
  }

  Future<void> _loadData(WidgetRef ref) async {
    if (_disposed) return;
    print('Loading Home Page data');
    try {
      if (_disposed) return;
      state = state.copyWith(isLoading: true);

      final user = await _getUserProfileUsecase.call();
      if (_disposed) return;
      state = state.copyWith(user: user, isLoading: true);

      ref.read(locationControllerProvider.notifier);

      final isConnected = await _connectivityService.isConnected();
      if (!isConnected) {
        print('Cannot load data: Device is offline');
        state = state.copyWith(
          isLoading: false,
          isOffline: true,
        );
        return;
      }

      try {
        final futures = await Future.wait([
          _getNotificationsUsecase.call(),
          _getDraftsUsecase.call(
            5,
            1,
            DateTime.now().year.toString(),
          ),
          _getEnvelopesToSignUsecase.call(
            5,
            1,
            DateTime.now().year.toString(),
          ),
          _getEnvelopesWaitingforOthersSummaryCount.call(
            'cosign',
            DateTime.now().year.toString(),
          ),
          _getNeedYourSignatureSummaryUsecase.call(
            'pending',
            DateTime.now().year.toString(),
          ),
          _getDraftsSummaryUsecase.call(
            'drafts',
            DateTime.now().year.toString(),
          ),
          _getYoutubeVideolinksUsecase.call(),
        ]);

        if (_disposed) return;

        final notifications = futures[0] as List<NotificationEntity>;
        final drafts = futures[1] as List<EnvelopeDataEntity>;
        final envelopesToSign = futures[2] as List<EnvelopeDataEntity>;
        final waitingforOthersSummaryCount = futures[3] as int;
        final needYourSignatureSummaryCount = futures[4] as int;
        final draftsSummaryCount = futures[5] as int;
        final youTubeVidoesList = futures[6] as List<KnowMoreEntity>;

        final hasData = drafts.isNotEmpty ||
            envelopesToSign.isNotEmpty ||
            waitingforOthersSummaryCount > 0;

        if (_disposed) return;
        state = state.copyWith(
          notifications: notifications,
          envelopesToSign: envelopesToSign,
          waitingforOthersSummaryCount: waitingforOthersSummaryCount,
          drafts: drafts,
          isLoading: false,
          hasData: hasData,
          needYourSignatureCount: needYourSignatureSummaryCount,
          draftsSummaryCount: draftsSummaryCount,
          youTubeVidoesList: youTubeVidoesList,
        );
      } catch (e) {
        print('Error fetching additional data: $e');
        if (_disposed) return;
        state = state.copyWith(isLoading: false);
      }
    } catch (e) {
      print('Error in loading data: $e');
      state = state.copyWith(isLoading: false);
    }
  }

  void startLoading() {
    state = state.copyWith(isLoading: true);
  }

  void stopLoading() {
    state = state.copyWith(isLoading: false);
  }

  Future<void> handleDraftClick(
      int documentId, WidgetRef ref, BuildContext context) async {
    final globalEnvelopeViewModel = ref.read(globalEnvelopeProvider.notifier);
    final documentPreviewViewModel =
        ref.read(documentPreviewPageProvider.notifier);

    state = state.copyWith(isLoading: true);

    try {
      // First get all draft details to find unique document IDs
      final draftDetails =
          await globalEnvelopeViewModel.getDraftsDetails(documentId);

      // If Drafts are empty, then open DocInitPage with initialStep as 3
      if (draftDetails.isEmpty) {
        await globalEnvelopeViewModel.getFileDataByDocumentId(documentId);
        context.pushNamed('DocInitPage', queryParameters: {'initialStep': '3'});

        state = state.copyWith(isLoading: false);
        return;
      }

      // Extract unique document IDs
      final uniqueDocumentIds =
          draftDetails.map((control) => control.documentId).toSet().toList();

      print('Unique document IDs found: $uniqueDocumentIds');

      // Fetch file data for each unique document ID
      for (int docId in uniqueDocumentIds) {
        print('Fetching file data for document ID: $docId');
        await globalEnvelopeViewModel.getFileDataByDocumentId(docId);
      }

      // Set drafts data after loading all documents
      final allParticipantsAssigned = await documentPreviewViewModel
          .setDraftsData(ref, context, documentId);

      if (allParticipantsAssigned) {
        context.pushNamed('SigningDocumentPreviewPage');
      } else {
        context.pushNamed('DocInitPage', queryParameters: {'initialStep': '3'});
      }
    } catch (e) {
      print('Error handling draft click: $e');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  // Future<void> getThumbnailImage(int documentId) async {
  //   try {
  //     final image = await _getThumbnailImageUsecase.call(documentId);
  //     state = state.copyWith(thumbnailImage: image);
  //   } catch (e) {
  //     print('Error getting thumbnail image: $e');
  //   }
  // }

  Future<String> getThumbnailImage(int documentId) async {
    try {
      final image = await _getThumbnailImageUsecase.call(documentId);
      return image;
    } catch (e) {
      print('Error getting thumbnail image: $e');
      return '';
    }
  }

  void openFreeTrialBottomSheet(BuildContext context) {
    openCustomBottomSheet(
      context: context,
      enableTapToClose: false,
      applySafeHeightConstraint: true,
      child: const FreeTrialComponent(),
    );
  }
}
