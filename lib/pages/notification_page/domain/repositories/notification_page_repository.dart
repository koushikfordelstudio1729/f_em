import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';

abstract class NotificationRepository {
  Future<List<NotificationEntity>> fetchNotifications();
  Future<NotificationEntity> markNotificationAsRead(
      NotificationEntity notification);
}
