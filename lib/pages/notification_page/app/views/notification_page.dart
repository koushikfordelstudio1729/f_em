import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/pages/notification_page/app/providers/notification_provider.dart';
import 'package:em_signer_flutter/pages/notification_page/app/views/widgets/notification_card_widget.dart';
import 'package:em_signer_flutter/pages/notification_page/app/views/widgets/notification_heade_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:em_signer_flutter/commons/components/connectivity/connectivity_provider.dart';
import 'package:em_signer_flutter/commons/presenters/providers/notification_service_provider.dart';

class NotificationPage extends ConsumerWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isConnected = ref.watch(connectivityNotifierProvider);
    final notificationState = ref.watch(notificationPageProvider);

    if (!isConnected) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        ref.read(notificationServiceProvider).showOfflineMessage(
          context,
          onRetry: () {
            print('Retrying connection...');
          },
        );
      });
    }

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Container(
          color: AppColors.brandNeutral100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const NotificationHeaderWidget(),
              if (notificationState.isLoading)
                const Center(child: CircularProgressIndicator())
              else
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16.0, vertical: 9.0),
                    itemCount: notificationState.notifications.length,
                    itemBuilder: (context, index) {
                      final reverseIndex =
                          notificationState.notifications.length - 1 - index;
                      return NotificationCardWidget(
                        notification:
                            notificationState.notifications[reverseIndex],
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
