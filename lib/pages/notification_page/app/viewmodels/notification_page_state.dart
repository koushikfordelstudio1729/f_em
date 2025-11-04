import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';

class NotificationPageState {
  final List<NotificationEntity> notifications;
  final List<NotificationEntity> filteredNotifications;
  final bool isLoading;

  NotificationPageState({
    this.notifications = const [],
    this.filteredNotifications = const [],
    this.isLoading = false,
  });

  NotificationPageState copyWith({
    List<NotificationEntity>? notifications,
    List<NotificationEntity>? filteredNotifications,
    bool? isLoading,
  }) {
    return NotificationPageState(
      notifications: notifications ?? this.notifications,
      filteredNotifications:
          filteredNotifications ?? this.filteredNotifications,
      isLoading: isLoading ?? this.isLoading,
    );
  }

  @override
  String toString() {
    return 'NotificationPageState(notifications: $notifications, isLoading: $isLoading)';
  }
}
