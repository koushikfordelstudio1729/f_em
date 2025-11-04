import 'package:em_signer_flutter/commons/presenters/providers/dio_provider.dart';
import 'package:em_signer_flutter/commons/utils/error_handler.dart';
import 'package:em_signer_flutter/commons/utils/services/notification_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/datasources/centralized_datasource.dart';

// Provide the CentralizedDatasource which depends on DioClient
final centralizedDatasourceProvider = Provider<CentralizedDatasource>((ref) {
  final dioClient = ref.read(dioClientProvider);
  final notificationService =
      NotificationService(); // Assuming this is set up somewhere
  final errorHandler = ErrorHandler(notificationService: notificationService);

  return CentralizedDatasource(
      dioClient: dioClient, errorHandler: errorHandler);
});
