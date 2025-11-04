import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/error_handler_provider.dart';
import 'package:em_signer_flutter/pages/notification_page/app/viewmodels/notification_page_state.dart';
import 'package:em_signer_flutter/pages/notification_page/data/datasources/notification_datasource.dart';
import 'package:em_signer_flutter/pages/notification_page/data/repositories/notification_repository_impl.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/repositories/notification_page_repository.dart';
import 'package:em_signer_flutter/pages/notification_page/domain/usecases/fetch_notifications_usecase.dart';
import 'package:em_signer_flutter/pages/notification_page/app/viewmodels/notification_page_viewmodel.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final notificationDatasourceProvider = Provider<NotificationRemoteDataSource>((ref) {
  return NotificationRemoteDataSource(ref.read(dioClientProvider), ref.read(errorHandlerProvider));
});

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepositoryImpl(ref.read(notificationDatasourceProvider));
});
final fetchNotificationsUseCaseProvider = Provider<FetchNotificationsUseCase>((ref) {
  return FetchNotificationsUseCase(ref.watch(notificationRepositoryProvider));
});

final notificationPageProvider = StateNotifierProvider<NotificationPageViewModel, NotificationPageState>((ref) {
  final fetchNotificationsUseCase = ref.watch(fetchNotificationsUseCaseProvider);
  return NotificationPageViewModel(fetchNotificationsUseCase);
});