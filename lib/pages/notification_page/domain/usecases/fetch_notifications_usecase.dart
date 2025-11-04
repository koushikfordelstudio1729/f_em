import 'package:em_signer_flutter/pages/notification_page/domain/repositories/notification_page_repository.dart';

import '../entities/notification_entity.dart';

class FetchNotificationsUseCase {
  final NotificationRepository notificationRepository;

  FetchNotificationsUseCase(this.notificationRepository);

  Future<List<NotificationEntity>> call() async {
    return await notificationRepository.fetchNotifications();
  }
}
