import 'package:em_signer_flutter/pages/home_page/domain/repositories/home_page_repository.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/entities/notification_entity.dart';

class GetNotificationsUsecase {
  final HomePageRepository _repository;

  GetNotificationsUsecase(this._repository);

  Future<List<NotificationEntity>> call() async {
    return _repository.getNotifications();
  }
}
