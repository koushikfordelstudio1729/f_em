import 'package:em_signer_flutter/pages/notification_page/domain/repositories/notification_page_repository.dart';

import '../../domain/entities/notification_entity.dart';
import '../datasources/notification_datasource.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource dataSource;

  NotificationRepositoryImpl(this.dataSource);

  @override
  Future<List<NotificationEntity>> fetchNotifications() async {
    final notifications = await dataSource.fetchNotifications();
    final entities = notifications.map((e) => e.toEntity()).toList();
    print(entities);
    return entities;
  }

  @override
  Future<NotificationEntity> markNotificationAsRead(
      NotificationEntity notification) {
    // TODO: implement markNotificationAsRead
    throw UnimplementedError();
  }
}
