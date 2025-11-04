import 'package:em_signer_flutter/commons/domain/entities/user_entity.dart';
import 'package:em_signer_flutter/pages/all_envelopes/domain/entities/envelope_data_entity.dart';
import 'package:em_signer_flutter/pages/home_page/domain/entities/know_more_entity.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';
import 'package:flutter/material.dart';

class HomePageState {
  final UserEntity? user;
  final List<NotificationEntity> notifications;
  final List<EnvelopeDataEntity> drafts;
  final List<EnvelopeDataEntity> envelopesToSign;
  final List<KnowMoreEntity> youTubeVidoesList;
  final int waitingforOthersSummaryCount;
  final int needYourSignatureCount;
  final int draftsSummaryCount;
  final bool isLoading;
  final bool isInitializing;
  final bool hasData;
  final bool isHomePageInitialized;
  final bool isOffline;
  final BuildContext? context; // Add this

  HomePageState({
    this.user,
    this.notifications = const [],
    this.envelopesToSign = const [],
    this.drafts = const [],
    this.youTubeVidoesList = const [],
    this.waitingforOthersSummaryCount = 0,
    this.needYourSignatureCount = 0,
    this.draftsSummaryCount = 0,
    this.isLoading = false,
    this.isInitializing = false,
    this.hasData = true,
    this.isHomePageInitialized = false,
    this.isOffline = false,
    this.context, // Add this
  });

  bool get showDataWidget => hasData;

  HomePageState copyWith({
    UserEntity? user,
    List<NotificationEntity>? notifications,
    List<EnvelopeDataEntity>? envelopesToSign,
    List<EnvelopeDataEntity>? drafts,
    List<KnowMoreEntity>? youTubeVidoesList,
    int? waitingforOthersSummaryCount,
    int? needYourSignatureCount,
    int? draftsSummaryCount,
    bool? isLoading,
    bool? isInitializing,
    bool? hasData,
    bool? isHomePageInitialized,
    bool? isOffline,
    BuildContext? context, // Add this
  }) {
    return HomePageState(
      user: user ?? this.user,
      notifications: notifications ?? this.notifications,
      envelopesToSign: envelopesToSign ?? this.envelopesToSign,
      drafts: drafts ?? this.drafts,
      waitingforOthersSummaryCount:
          waitingforOthersSummaryCount ?? this.waitingforOthersSummaryCount,
      needYourSignatureCount:
          needYourSignatureCount ?? this.needYourSignatureCount,
      draftsSummaryCount: draftsSummaryCount ?? this.draftsSummaryCount,
      youTubeVidoesList: youTubeVidoesList ?? this.youTubeVidoesList,
      isLoading: isLoading ?? this.isLoading,
      hasData: hasData ?? this.hasData,
      isHomePageInitialized:
          isHomePageInitialized ?? this.isHomePageInitialized,
      isInitializing: isInitializing ?? this.isInitializing,
      isOffline: isOffline ?? this.isOffline,
      context: context ?? this.context, // Add this
    );
  }
}
