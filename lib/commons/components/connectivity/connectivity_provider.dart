import 'package:em_signer_flutter/commons/components/connectivity/connectivity_viewmodel.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/home_page_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final connectivityNotifierProvider =
    StateNotifierProvider<ConnectivityNotifier, bool>(
  (ref) => ConnectivityNotifier(
    ref.read(connectivityServiceProvider), // Inject the ConnectivityService
    ref.read(notificationServiceProvider), // Inject the NotificationService
  ),
);
