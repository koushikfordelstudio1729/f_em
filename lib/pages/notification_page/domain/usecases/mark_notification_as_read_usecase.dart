import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/repositories/notification_page_repository.dart';

class MarkNotificationAsReadUsecase {
  final NotificationRepository notificationRepository;

  MarkNotificationAsReadUsecase(this.notificationRepository);

  Future<NotificationEntity> call(NotificationEntity notification) async {
    return await notificationRepository.markNotificationAsRead(notification);
  }
}