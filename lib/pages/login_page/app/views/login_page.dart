import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:em_signer_flutter/commons/components/backdrop_loader/app/views/backdrop_loader.dart';
import 'package:em_signer_flutter/commons/components/biometric_credential/app/provider/biometric_provider.dart';
import 'package:em_signer_flutter/commons/components/text/app/views/custom_text_library.dart';
import 'package:em_signer_flutter/commons/constants/app_colors.dart';
import 'package:em_signer_flutter/commons/utils/services/centralized_local_storage_service.dart';
import 'package:em_signer_flutter/pages/home_page/app/providers/isfreetrial_provider.dart';
import 'package:em_signer_flutter/pages/login_page/app/providers/login_page_provider.dart';
import 'package:em_signer_flutter/pages/login_page/app/views/widgets/login_form_widget.dart';
import 'package:em_signer_flutter/pages/login_page/app/views/widgets/login_header_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../../commons/utils/services/push_notification_service.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginState createState() => _LoginState();
}

class _LoginState extends ConsumerState<LoginPage> {
  final _navigatorKey = GlobalKey<NavigatorState>();
  late CentralizedLocalStorageService _storageService;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _enablePushNotifications(ref, context);
      // ref.read(loginPageProvider.notifier).tryBiometricAutoLogin(ref, context);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _storageService = CentralizedLocalStorageService();
      removeRegionIfExists(_storageService);
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.invalidate(biometricProvider);
    ref.invalidate(freeTrialProvider);

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (bool didPop, dynamic result) {
        ref.invalidate(loginPageProvider);
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(
                    start: 16.0, end: 16.0, top: 40.0, bottom: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const LoginHeaderWidget(),
                    // const SizedBox(height: 16.0),
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            H1Medium(
                                text: AppLocalizations.of(context)?.login ??
                                    'Login'),
                            const SizedBox(
                              height: 4,
                            ),
                            B3Medium(
                              text: AppLocalizations.of(context)
                                      ?.access_your_account_and_all_its_features_stay_organized_and_keep_track_of_your_progress ??
                                  'Access your account and all its features. Stay organized and keep track of your progress.',
                              color: AppColors.brandNeutral600,
                            ),
                            const SizedBox(
                              height: 24,
                            ),
                            const LoginForm(),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (ref.watch(loginPageProvider).isLoading)
                const BackdropLoader(),
            ],
          ),
        ),
      ),
    );
  }

  void _enablePushNotifications(WidgetRef ref, BuildContext context) async {
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt >= 33) {
        // For Android 13+
        final status = await Permission.notification.request();
        print('Notification permission status: $status');
      }
    }
    await PushNotificationService().initialize(ref, context);
  }

  void removeRegionIfExists(
      CentralizedLocalStorageService storageService) async {
    final selectedRegion = await _storageService.getData('selectedRegion');
    if (selectedRegion != null) {
      await _storageService.deleteData('selectedRegion');
    }
  }
}
