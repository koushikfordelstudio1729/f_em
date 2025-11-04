import 'package:em_signer_flutter/pages/notification_page/app/viewmodels/notification_page_state.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/usecases/fetch_notifications_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class NotificationPageViewModel extends StateNotifier<NotificationPageState> {
  final FetchNotificationsUseCase _getNotificationsUsecase;

  NotificationPageViewModel(
    this._getNotificationsUsecase,
  ) : super(NotificationPageState()) {
    fetchNotifications();
  }

  // Fetch the list of notifications
  Future<void> fetchNotifications() async {
    state = state.copyWith(isLoading: true);
    final notifications = await _getNotificationsUsecase.call();
    state = state.copyWith(notifications: notifications, isLoading: false);
    print("notiificatiooooooooooooooooon");
    for (var notification in state.notifications) {
      print('Notification: ${notification.notificationId}');
    }
  }
}
